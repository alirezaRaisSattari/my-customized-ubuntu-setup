while read -r package _ || [[ $package ]]; do
  [[ $package && $package != '#'* ]] || continue
  [[ $package =~ ^[a-z0-9][a-z0-9.+-]*$ ]] || { echo "Invalid package: $package" >&2; exit 2; }
  packages+=("$package")
done < packages.txt
