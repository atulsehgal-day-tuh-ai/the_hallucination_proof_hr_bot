# OneDrive's "cloud sync" system conflicts with uv's default behavior, which tries to create "hardlinks" (shortcuts) to save space. OneDrive sees these shortcuts and blocks them, triggering os error 396.

# The Fix
# Run the sync command with the copy mode flag to force uv to physically copy the files instead of linking them.

# Run this exact command in your terminal:

python -m uv sync --link-mode=copy