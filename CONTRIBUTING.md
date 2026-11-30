# Contributing to Port

Thanks for helping out! Port is a set of patches on top of Chromium, so
contributing means adding or changing a patch.

## Getting set up

Follow the build steps in the README. In short:

```bash
scripts/setup.sh   # download Chromium at the right commit
scripts/apply.sh   # apply Port's patches
scripts/build.sh   # build Port
```

## Making a change

1. Make your change in `~/chromium/src` on the `port` branch.
2. Build and test it with `scripts/build.sh`.
3. Commit it in Chromium with a clear message, like `Add pinned tabs`.
4. Run `scripts/export.sh` to regenerate `patches/`.
5. Open a pull request with the new or changed patch.

## Guidelines

- One feature per patch. Small patches are easier to review and easier to
  re-apply when Port moves to a newer Chromium.
- Mark Port's changes in Chromium files with a `// Port:` comment.
- Put brand-new files in their own folder where you can, instead of growing
  existing Chromium files.
- Never commit API keys, signing certificates, or other secrets.

## Reporting bugs

Open an issue with what you did, what you expected, what happened, and your
macOS version.
