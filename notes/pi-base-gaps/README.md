# What we have that π-Base lacks

Status: one-off analysis, 2026-11-30. **Stale: regenerate before relying on it.**

`report.md` compares our Lean-verified rows and implications with the pinned π-Base snapshot
(`data/sources/pi-base/`, commit `3e5220e8` of pi-base/data, 2026-11-28; 227 spaces, 251 properties, 948 theorems).
It finds values π-Base has no value for (asserted or deduced), values where it disagrees with us, implications of ours
its theorems do not give, and rows and properties of ours with no π-Base counterpart.

How it was produced: the repository was exported with `git archive` at the commit that held batch 3's staged parcels
and hand-backs (commits `4a02e85` / `97e8985`, before batch 3 was integrated) into a scratch directory, and the scripts
were run inside that copy, writing `results.json` and `report.md` one directory up. "Published" in the report means
the 126 rows then in `content/`; "staged" means the 57 batch-3 rows then in `staging/spaces/`, loaded with the staged
theory in `staging/theory/` as `remaining` does. All 57 have been integrated since, so every row of the report is now
published, and the one disagreement it found (the integer broom's complete normality) is now pinned in
`data/crosswalks/content--sources/differences.yaml`.

- `analyse.py`: the comparison (sections A to E), written to `../results.json`. Run from the root of the exported copy:
  `uv run python ../analyse.py`.
- `analyse2.py`: a SAT cross-check (pysat) of section C, the implications.
- `sanity.py`: a hand check of three cells against `traits.yaml` read directly.
- `mkreport.py`: writes `../report.md` from `results.json`.

To regenerate on the current state: export the repository to a scratch directory, place these scripts one level above
the copy (they read and write `../results.json` and `../report.md`), run `analyse.py`, `analyse2.py` and `mkreport.py`
from inside the copy, and copy the report back here. Now that no rows are staged, the "staged" columns will be empty.
The scripts are one-off and untested, like the other scripts under `notes/`; π-Base itself may also have changed since
the pinned snapshot, and nothing here was checked against the live site.

Any report to π-Base is made by the project owner, never by an agent, and none is planned.

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who reviews it
and is responsible for it.
