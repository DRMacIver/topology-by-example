# Working conditions for every parcel of sat-sampling batch 1

Read first: `AGENTS.md`; `content/README.md` ("Theorems", "Values", "Lean", and "Adding a space" if you
add one); `docs/agents/lean.md`; `../research.md`; your results file and its `.check.md` under
`notes/sat-sampling/results/` (the check file wins where they differ, and contains repairs).

- **Every statement in the results files is an informal claim checked once, against the property
  pages.** You prove it against our Lean definitions. If a statement is false or needs an extra
  hypothesis for our Lean type, say so in the hand-back with the argument; never force it. Prefer the
  most general natural statement. Before proving anything, search the library (`grep -rn` under
  `lean/TopologyByExample/`, and `content/theorems/`) for an existing declaration or record: several of
  these facts may already exist under another name, in which case cite it and add only the record.
- **No git commands that change state** (no add, commit, stash, checkout, reset). The coordinator commits.
- **Records only under `staging/theory/sat-<parcel>/`** (`theorems/`, `properties/`, `operators/`, and for
  values on existing spaces `spaces/<space-id>/<property-id>.md`), laid out as in `content/`. New spaces go
  through `uv run tools/new_space.py` into `staging/spaces/<id>/` (always pass `--book ''` unless the space
  is in the book). Never edit `content/`, `data/`, generated Lean files, `lean/TopologyByExample.lean` or
  `lean/README.md`: what those need goes in the hand-back.
- **Lean only in `lean/TopologyByExample/Wip/Sat<Parcel>*.lean`**, with Mathlib's header
  (`Copyright (c) 2026 David R. MacIver. All rights reserved.`, `Authors: David R. MacIver`) and a module
  docstring ending: "This file was written by Claude (Anthropic's AI model) working under the direction of
  David R. MacIver, who reviews it and is responsible for it." Build only your own modules
  (`cd lean && lake build TopologyByExample.Wip.Sat<Parcel>`); never the whole library, never Mathlib from
  source, never `lake update`, never clear caches. Another worker may be building: if lake reports a build
  in progress, wait and retry. No errors, no warnings, no `sorry`, standard axioms only, Mathlib style,
  every declaration documented.
- **Each theorem record**: `kind: implication` with `hypotheses` and `conclusion` literals (a forbidden
  combination {A, B, not C} is "A and B imply C"; choose the natural direction), `status: lean`, `lean:` a
  declaration with exactly the shape the generator expects (`content/README.md`, "Theorems" and "Lean":
  class hypotheses by instance search, the others explicit in order). A result that is not an implication
  between recorded properties is `kind: general`. Body: `## Statement` and `## Proof` in our own words to
  `content/STYLE.md` (no project-internal framing, no mention of Lean, no inline citations; a classical
  theorem's source goes in `references` only if you actually checked it, otherwise leave it out and say
  so in the hand-back). Never describe a result as new.
- **Each value on an existing space**: a value file as `content/README.md` describes, `status: lean`, with
  the Lean statement the property's content expression, and a short prose proof. Assert only values our
  theorems do not derive (`uv run python -m topology_by_example.remaining <space-id>`).
- **Before handing back**, run the real generator on a scratch copy with your staged records added and
  build it:

  ```sh
  tmp=$(mktemp -d); cp -R content "$tmp/content"
  cp -R staging/theory/sat-<parcel>/theorems/. "$tmp/content/theorems/" 2>/dev/null   # likewise spaces/<id>/ files
  uv run tools/gen_content_check.py --content "$tmp/content" \
      --output lean/TopologyByExample/Wip/ScratchSat<Parcel>.lean --slice-output "$tmp/SliceCheck.lean"
  # add after its imports:  public import TopologyByExample.Wip.Sat<Parcel>
  (cd lean && lake build TopologyByExample.Wip.ScratchSat<Parcel>)
  rm lean/TopologyByExample/Wip/ScratchSat<Parcel>.lean
  ```

  The generator may write several shard files next to `--output`; build the ones that contain your
  records (grep for your declaration names), and delete every scratch file afterwards. If that is too
  large to build in reasonable time, cut it down to the checks of your own records and say so.
- **Use the triage.** `notes/sat-sampling/batch-1/triage.yaml` (summary: `triage.md`) lists, for each
  ledger theorem, a proposed record id with `hypotheses` and `conclusion`, whether an existing record
  already states it (`existing:`: then add nothing), and whether it is a corollary recorded
  implications already chain to (`follows_from`: then no record, but make sure the statements it
  follows from are recorded or in your parcel). The triage is bookkeeping by another agent: check
  each entry you rely on. Where it says a supporting implication is missing (for example "σ-discrete
  base ⇒ σ-locally finite base"), that implication is yours if it is in your results file's area.
- **Lessons from the pilot parcel (T-A).**
  - Declaration shape: the generator makes a hypothesis an instance binder only when the property's Lean
    expression is exactly `Name X` (a class applied to the space); anything else (`KOmega b X`, a
    negation, a `Prop`-valued def) is an explicit argument `(h : ...)`, in the order of `hypotheses`.
    See `CLASS_EXPR_RE` in `src/topology_by_example/content_lean.py`, and the pilot's records and
    `lean/TopologyByExample/Wip/SatA.lean` for worked examples.
  - Definitions not exposed by another module need `import all <Module>` to unfold; private lemmas of
    other files cannot be reused (copy, or prove afresh).
  - The Mathlib pin has deprecated names; the build shows them as warnings: use the suggested names.
  - Scratch check: the generator writes the whole content check (an `--output` file plus a
    `ScratchSat<Parcel>/` shard directory). Do not build all of it: find the generated `example` blocks
    for your records (grep the shards for your declaration names), copy them with the file's header,
    `open`s and universe lines into one small scratch module that imports your Wip modules, and build
    that. Delete the scratch file and the shard directory afterwards.
  - Edit files with your editing tools or python, not `sed -i` (macOS `sed` differs).
- **If the generator is slow** (the machine is shared; give it ten minutes at most, one run only): kill it and
  instead build a scratch module with one `example` per record in the generator's declaration shape (copy
  the shape from a generated example in `lean/TopologyByExample/Generated/` for a similar record), and say
  so in the hand-back. The integrator runs the real generator.
- **Lessons from the first new-space parcel (SJ)**, for parcels that add spaces:
  - `new_space.py` writes a stub `lean/TopologyByExample/Wip/<Id>.lean` and `lean: null` in the index: delete
    the stub and point the index's `lean.module` at your own `Wip/SatS…` module by hand.
  - The generator refuses to run while a staged space's module is under `Wip/`, so for the scratch check drop
    the `module:` line from the scratch copy of the index, import your Wip module by hand, and build only
    the `example` blocks for your own records. Copy only your own parcel's records into the scratch content
    (other parcels' staged theorems can conflict with existing value files).
  - `remaining <id>` and `new_space.py --check` each take over a minute: run each once. Assert the base
    values first, then only what `remaining` still lists as unknown among the witnessed literals; many
    are derived.
- **Budget and staging of results.** Do the short results first and write the hand-back as you go
  (`notes/sat-sampling/batch-1/handbacks/<parcel>.md`): a long classical proof that will not fit a
  parcel-sized effort is left as a clearly marked unfinished Wip file (no `sorry` in a module you report
  as building: keep unfinished work in a separate `...Unfinished.lean` that nothing imports) with a note
  of where it stands.
- **Hand-back** (the file above; your final message is a ten-line summary of it): each record with its
  declaration; what was already in the library; what differs from the results file and why; what
  resisted and where it stands; anything the integrator must do in shared files; every file created or
  changed.

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
