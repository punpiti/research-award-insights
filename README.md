# research-award-insights

Standalone GitHub Pages site for the Kasetsart University research award insights report.

Live site:

- https://punpiti.github.io/research-award-insights/

## Publish

Set GitHub Pages to deploy from:

- Branch: `main`
- Folder: `/ (root)`

The site entrypoint is `index.html`.

## Status Check

Use the fixed live URL for this project. Do not infer it from the parent workspace remote, because this folder may be checked out inside `ku-president-profile`.

```bash
bash check_pages.sh
```

## Local Development

```bash
bash run_local.sh
```

Use a custom port:

```bash
bash run_local.sh 9000
```

## Deploy Check

This project is intentionally separate from `KU/president/docs` and `KU/president/vision/qna`.

```bash
bash deploy_github_pages.sh
```

After this folder is a standalone checkout of `punpiti/research-award-insights` and local changes are committed:

```bash
bash deploy_github_pages.sh --push
```
