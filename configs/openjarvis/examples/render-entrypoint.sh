#!/bin/sh
echo OPENJARVIS_START
id
ls -l /app/configs/openjarvis/examples/render-free.toml
command -v jarvis
python3 -u -c "import openjarvis; print('import openjarvis ok', openjarvis.__version__)"
echo IMPORT1_EXIT:$?
python3 -u -c "import openjarvis.cli; print('import openjarvis.cli ok')"
echo IMPORT2_EXIT:$?
jarvis "$@"
code=$?
echo OPENJARVIS_EXIT:$code
exit $code
