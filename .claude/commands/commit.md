Commit the changes made with a clear, concise commit message following conventional commits format (e.g., "feat: add user authentication" or "fix: resolve null pointer"). Keep messages under 50 characters for the subject line.

Branch management:
- If on 'development' branch: Create and switch to a new branch using the commit type from the conventional commit message
  - Branch format: anshul/<type>/<descriptive-feature-name>
  - Extract <type> from commit message (feat, fix, refactor, chore, docs, test, style, perf, ci, build)
  - Examples:
    - "feat: add login" → anshul/feat/user-authentication
    - "fix: null pointer in user service" → anshul/fix/null-pointer-user-service
    - "refactor: cleanup database" → anshul/refactor/cleanup-database-layer
- If already on a feature branch: Commit directly to current branch
- Use kebab-case for all auto-generated branch names

After committing, push the changes to remote with `git push -u origin <branch-name>`.

Post-push actions:
- Ask user if they want to create a Pull Request
- If yes, generate BitBucket PR URL:
  - Get repository name using: `git remote get-url origin` (extract repo name from URL)
  - Get current branch name
  - Get all commits on current branch that aren't in development: `git log development..HEAD --oneline`
  - Determine PR title:
    * If single commit: Use that commit message as title
    * If multiple commits: Show all commit messages and ask user derive title from branch name (e.g., "anshul/feat/user-auth" → "feat: User Authentication")
  - Format: https://bitbucket.org/avon-doms/<repo>/pull-requests/new?source=<current-branch>&dest=development&title=<URL-encoded-title>
  - dest is ALWAYS 'development'
  - Display the full URL for the user to open

CRITICAL: NEVER stage, commit, or push pom.xml - always exclude it even if modified.
