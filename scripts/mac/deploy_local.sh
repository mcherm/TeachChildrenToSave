# ========== Deploy on Tomcat 11 locally ==========

# Expects to be run from the root of the TeachChildrenToSave
# The Tomcat location is set in tomcat_env.sh (same directory as this script).
source "$(dirname "$0")/tomcat_env.sh"

# stop currently running server (if any)
"$CATALINA" stop

# Remove existing webapp
rm "$WEBAPPS_DIR/TeachChildrenToSave.war"

# Remove the unpacked webapp and Tomcat's compiled JSPs. Maven stamps every
# file in the war with the same fixed date (for reproducible builds), so
# Tomcat can't tell that a JSP has changed and would keep serving the old
# compiled version unless we clear these out.
rm -rf "${WEBAPPS_DIR:?}/TeachChildrenToSave"
rm -rf "${WORK_DIR:?}/TeachChildrenToSave"

# Remove logs
rm "$LOGS_DIR"/*

# copy over the newly built tool
cp ./target/TeachChildrenToSave.war "$WEBAPPS_DIR"

# start the server on port 8080
"$CATALINA" start

# Tell the user where to find it (Tomcat takes a few seconds to unpack the war)
echo ""
echo "Deployed. Once Tomcat finishes starting, visit:"
echo "    http://localhost:8080/TeachChildrenToSave     (DE site)"
echo "    http://127.0.0.1:8080/TeachChildrenToSave     (FL site)"
