# ========== Stop the local Tomcat 11 ==========

# Expects to be run from the root of the TeachChildrenToSave
# The Tomcat location is set in tomcat_env.sh (same directory as this script).
source "$(dirname "$0")/tomcat_env.sh"

# stop currently running server (if any)
"$CATALINA" stop
