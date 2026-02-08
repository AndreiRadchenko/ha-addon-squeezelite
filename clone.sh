CLONEZ="1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20"
MASTER="squeezelite"
FILEZ="CHANGELOG.md  DOCS.md  Dockerfile  README.md  build.json  config.yaml  icon.png  logo.png  patches  rootfs  squeezelite"

# Choose a sed command that works on both macOS (BSD sed) and GNU sed
if sed --version >/dev/null 2>&1; then
    SED_INPLACE="sed -i"
else
    SED_INPLACE="sed -i ''"
fi

set -u 
touch ${MASTER}/config.yaml || exit 1

for i in ${CLONEZ};do
	mkdir -p ${MASTER}${i}
	( cd ${MASTER} ; cp -R ${FILEZ} ../${MASTER}${i}/ )
	${SED_INPLACE} "s/name: Squeezelite/name: Squeezelite Clone ${i}/" ${MASTER}${i}/config.yaml
	${SED_INPLACE} "s/slug: squeezelite/slug: squeezelite${i}/" ${MASTER}${i}/config.yaml
done

