#!/usr/bin/env bash
# statusLine: el % de contexto siempre a la vista, para «cerrar antes que compactar»
# sin tener que preguntarlo. Lee el JSON que Claude Code manda por stdin.
IN="$(cat)"
pct="$(jq -r '.context_window.used_percentage // empty' <<<"$IN")"
modelo="$(jq -r '.model.display_name // .model.id // empty' <<<"$IN")"
dir="$(basename "$(jq -r '.workspace.current_dir // .cwd // "."' <<<"$IN")")"
# Cuota del plan para el indicador de la barra de GNOME (extensión claude-cuota).
# Cada sesión trae la foto de su última respuesta: una sesión ociosa reporta un
# porcentaje viejo. Dentro de una ventana el uso sólo sube, así que se combina:
# ventana más nueva gana; misma ventana (±2 min), gana el porcentaje mayor.
rl="$(jq -c '.rate_limits // empty' <<<"$IN")"
if [ -n "$rl" ]; then
  cache="${XDG_CACHE_HOME:-$HOME/.cache}/claude-cuota.json"
  (
    flock -w 2 9 || exit 0
    viejo="$(cat "$cache" 2>/dev/null)"; [ -n "$viejo" ] || viejo='{}'
    jq -cn --argjson v "$viejo" --argjson n "$rl" --argjson ahora "$(date +%s)" '
      def vigente: . != null and (.resets_at // 0) > $ahora;
      def combinar(a; b):
        if   (a | vigente | not) then b
        elif (b | vigente | not) then a
        elif (b.resets_at - a.resets_at) > 120 then b
        elif (a.resets_at - b.resets_at) > 120 then a
        elif b.used_percentage >= a.used_percentage then b else a end;
      reduce ((($v | keys) + ($n | keys)) | unique[]) as $k ({};
        combinar($v[$k]; $n[$k]) as $c | if $c == null then . else .[$k] = $c end)
    ' >"$cache.$$" && mv -f "$cache.$$" "$cache"
  ) 9>"$cache.lock"
fi
if [ -n "$pct" ]; then
  p=${pct%.*}
  if   [ "$p" -ge 70 ]; then sem="🔴"; nota="  cierra y abre otro chat"
  elif [ "$p" -ge 40 ]; then sem="🟡"; nota=""
  else sem="🟢"; nota=""; fi
  printf '%s contexto %s%%%s · %s · %s\n' "$sem" "$p" "$nota" "$modelo" "$dir"
else
  printf '%s · %s\n' "$modelo" "$dir"
fi
