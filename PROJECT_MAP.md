# Mauri student
- Flutter entry: app/lib/main.dart. In app/lib/src, student_app.dart and ui.dart handle screens, models.dart data, storage.dart persistence and file_reader.dart reading. Check Arabic/French and offline behavior for UI or storage changes.
- Worker: backend/src, backend/test, backend/migrations and backend/wrangler.toml. Import pipeline: scripts/import_library.py and scripts/tests.
- Worker: npm --prefix backend test. Import: python -m unittest discover -s scripts/tests -v. Flutter: from app run flutter pub get, flutter analyze and flutter test. See scripts/bootstrap_flutter.sh for platform setup.
- Check backend-tests and Android workflows on the same revision before repeating work. Publishing, imports and remote migrations are separate operations.

## Small outputs
Use git diff --stat <base>...HEAD for committed scope plus git status --short for local changes. Inspect relevant hunks and new files. For large searches use git grep -l first.
For noninteractive checks, prefix the command with bash .github/brief.sh (Git Bash on Windows). It returns the command status and limits output. Set BRIEF_KEEP=1 to retain a private temporary log for diagnosis, then remove it. Avoid retaining secrets. Use normal output for interactive commands.

## Search
From root: `bash .github/find.sh download app/lib/src/student_app.dart`. Five matching lines per page, up to 135 characters each. Prefix with PAGE=2 for the next page. Literal case-insensitive search covers tracked source files by default. Pass explicit paths for config, docs or other files. Check untracked files separately. Exit 1 means no matches. For complete context use git grep -n -F or read the relevant range. Inspect all affected callers for cross-cutting changes.
