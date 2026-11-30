# Parcel R: checking a staged construction whose arguments are staged

Brief for one agent. Size: **small**. Depends on: nothing. Starts at once. Blocks nothing outright, but
without it the constructed rows of parcels S1, S2, S3, S4 and S8 can only be checked after their
arguments are promoted.

Read: `content/README.md` ("Adding a space", "Adding a family or a member"), `src/topology_by_example/staging.py`
(`check`, `staged_family`, `promote`), `tests/` for the staging tests.

## The problem

`uv run tools/new_space.py <id> --check` copies `content/` to a temporary directory and adds the one staged
space (and the staged family it is a member of). A staged space built by an operator whose argument is
itself staged (batch 1: `plane` over `real-line`, `torus` over `circle`, `cantor-set` over the staged member
`finite-discrete`, `double-pointed-cocountable` over `cocountable-reals`, `tychonoff-plank` over
`omega-one-plus-one` and `fort-countable`, ...) then fails to load: the argument is not a space of the copy.

## What to do

1. In `check`, also copy every staged space the staged space's `construction.args` name (recursively:
   an argument may itself be a staged construction), with each one's staged family where it has one. Report
   problems of those dependencies under `elsewhere` (they are the other space's business), and keep the
   space's own `blocking`, `open_cells` and `to_pin` as now.
2. `promote` must refuse a space whose construction argument is still staged (promoting it first would
   leave `content/` invalid), with a message naming the argument to promote first.
3. `remaining <id>` already loads all of `staging/` on top of `content/` (check that a staged construction
   over a staged argument is reported correctly; fix if not).
4. Tests: a fixture with a staged base space and a staged product over it: `--check` passes on the product;
   `--promote` of the product before the base is refused.
5. Docs: one sentence in `content/README.md` ("Adding a space", step 4), and `CLAUDE.md` only if it
   describes the check in that detail (it does not at present).

## Done when

`uv run pytest tests/` passes (the staging tests and the rest); hand back the behaviour change in two lines.
Commit your change to `main` as a checkpoint (CLAUDE.md, "Git"), with the session's trailer.
