# Jenner compatibility tests

This directory was added by a pull request from the
[Jenner](https://jenneranalytics.com) project. Each `tNNN_*` subdirectory
contains a SAS bundle generated from the legacy SAS scripts in this
repository (`Consume/legacy_sas/`). The goal is to show that Jenner — a
SAS-compatible engine — runs this repository's count-processing code and
produces the expected log and listing.

## What's in here

```
jenner-check/
├── README.md                # this file
├── run_jenner.sh            # mac/linux runner (curl)
├── run_jenner.bat           # Windows runner
├── run_jenner.sas           # SAS-side runner
├── t001_build1_freq/        # fixed-width parser + PROC FREQ
├── t002_build2_means/       # per-county PROC MEANS
├── t003_build4_freq_crosstab/ # PROC FREQ + route*county crosstab
└── t004_build3am_print/     # PROC PRINT A.M. peak detail
    ├── script.sas           # the SAS under test (inline sample data)
    ├── autoexec.sas         # options applied before the script
    ├── expected.json        # fields pinned from a passing run
    ├── expected/            # human-readable log/output snapshot
    └── meta.json            # source file + what was adapted
```

Each bundle is self-contained: a small inline `DATALINES` sample stands
in for the external `c:\counts\…\count*.dat` files the originals read, so
the scripts run anywhere without your data.

## How to run it

From inside `jenner-check/`:

```bash
./run_jenner.sh --all          # run every bundle
./run_jenner.sh t001_build1_freq   # run one
```

Each bundle's `script.sas` (prefixed with its `autoexec.sas`) is sent to
the Jenner API and the log, listing, and any datasets come back. You can
also paste any `script.sas` into the hosted workspace at
[jenneranalytics.com](https://jenneranalytics.com).

## Optional: Jenner Compatible badge

```markdown
[![Jenner Compatible](https://jenneranalytics.com/badges/jenner-compatible.svg)](https://jenneranalytics.com)
```

Entirely optional — merging this PR is not a commitment to display
anything.

## Don't want future PRs from us?

Reply to this PR with `no-more-prs` (case-insensitive) anywhere in a
comment, or open an issue titled `jenner-check: opt out`. We'll record
your repo as do-not-contact and stop automated PRs.

## About this project

Jenner is a SAS-compatible engine. Full context is at
[jenneranalytics.com](https://jenneranalytics.com).
