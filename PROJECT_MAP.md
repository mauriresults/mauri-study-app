# Mauri student
GitHub reads: use inclusive lines at one commit. Check blob prefix and symbol. If stale, find by name. Expand for dependencies. Never overwrite a file with a slice.
- app/lib/src/student_app.dart @d9ae67629f: download 122-140, homePage 265-328, libraryPage 360-405
- app/lib/src/storage.dart @39920b6611: sync 98-131, _download 160-223

## Navigation and checks
- Flutter entry: app/lib/main.dart. In app/lib/src, student_app.dart and ui.dart handle screens, models.dart data, storage.dart persistence and file_reader.dart reading. Check Arabic/French and offline behavior for UI or storage changes.
- Worker: backend/src, backend/test, backend/migrations and backend/wrangler.toml. Import pipeline: scripts/import_library.py and scripts/tests.
- Worker: npm --prefix backend test. Import: python -m unittest discover -s scripts/tests -v. Flutter: from app run flutter pub get, flutter analyze and flutter test. See scripts/bootstrap_flutter.sh for platform setup.
- Check backend-tests and Android workflows on the same revision before repeating work. Publishing, imports and remote migrations are separate operations.

## Focused reads
- Use individual ranges for discovery only. For edits use current full source or a context-checked patch. Preserve unrelated changes and check the resulting diff. Refresh stale entries when practical.
- From root: `bash .github/find.sh download app/lib/src/student_app.dart`. Literal tracked-source search, five clipped hits per page. Prefix PAGE=2 for more. Pass paths for docs/config and inspect untracked files separately. Exit 1 means no matches.
- For noninteractive checks, bash .github/brief.sh preserves exit status. BRIEF_KEEP=1 keeps a temporary log for follow-up. Avoid secrets, delete after use. Use Git Bash on Windows.
