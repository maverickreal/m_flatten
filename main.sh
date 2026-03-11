find . -mindepth 2 -type f -print0 \                             
| while IFS= read -r -d '' f; do
    new=$(printf '%s' "${f#./}" | tr '/' '_')
    base="${new%.*}"; ext="${new##*.}"
    if [ "$base" = "$new" ]; then dest="./$new"; else dest="./$base.$ext"; fi
    i=1
    while [ -e "$dest" ]; do
      if [ "$base" = "$new" ]; then dest="./${base}_$i"; else dest="./${base}_$i.$ext"; fi
      i=$((i+1))
    done
    mv -v -- "$f" "$dest"
  done && find . -mindepth 1 -type d -empty -delete
