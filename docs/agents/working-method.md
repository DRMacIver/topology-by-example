# Working method

Part of the agent guide; start at [`AGENTS.md`](../../AGENTS.md), which states the method in brief. This file
gives the detail: how a batch of work (a study, a batch of grid rows) has been run, and the lessons learned. The
examples to copy are `notes/grid-completion/batch-3/` (`research.md`, `parcels/*.md`, `handbacks/summary.md`)
and the batch-2 and batch-1 directories beside it.

## The pipeline

Delegation is optional, as the owner clarified on 2026-11-30. Use sub-agents where helpful;
their availability does not require using them. The pattern below records the approach used
for the earlier Claude batches. It can also be followed serially, keeping writing and
independent checking separate. Parcel briefs and worker hand-backs apply when work is delegated.

1. **Research note** (`notes/<phase>/<batch>/research.md`): what the batch covers, each row or result with its
   expected values, the missing general theory, risks and decisions for the owner, and the parcels. Tag every
   claim by how it is known: computed by the package's own tools, checked in Mathlib at the pin, from a source
   (π-Base, the book), the author's own unverified argument, or an estimate. Mark every structural claim (X is a
   product / extension / subspace of Y; X is homeomorphic to Z) as **verified** (say how) or **expected** (to be
   checked first by the worker).
2. **Parcel briefs** (`notes/<phase>/<batch>/parcels/*.md`): one self-contained brief per worker, saying what to
   read, what to build, which general lemmas it owns (each lemma has exactly one owner, to avoid two workers
   proving the same thing), the working conditions below, and when it is done. Theory parcels (new properties,
   implications, transfers) come first, since the others cite their results; a worker that needs a record not yet
   staged asserts the main value directly and switches to the fact when the record appears.
3. **Parallel workers.** Each writes only under `staging/` (`staging/spaces/<id>/`, `staging/families/<id>/`,
   `staging/theory/<parcel>/`) and in its own `lean/TopologyByExample/Wip/<Name>.lean`, builds only its own modules
   (`lake build TopologyByExample.Wip.<Name>`), and **never runs a state-changing git command** (no commit, add,
   stash, reset or checkout). Shared and generated files (`content/`, `data/`, the generated Lean files,
   `lean/TopologyByExample.lean`, `lean/README.md`) are left to the integrator; what they need goes in the
   hand-back.
4. **Commit each returned parcel.** The coordinator commits each parcel's files as it hands back, with explicit
   paths (`git commit -- <paths>`), so that nothing another worker has staged is swept in.
5. **One serial integration** (an integration brief like `parcels/I-integration.md`, with a summary of the
   hand-backs like `handbacks/summary.md`, which wins where the two differ): theory first, then base rows, then
   constructed rows; Lean moved out of `Wip/` with `git mv`; the generated files regenerated; source differences
   pinned with notes; space groups and docs updated.
6. **Prose pass.** Each new page's definition, description and results are written or polished to
   `content/STYLE.md` in one pass, touching only the bodies, never the front matter.
7. **Independent check of the mathematics of the prose**, in a separate pass by the strongest model available, in
   groups of related pages: every definition against the Lean type, every result's statement against its
   declaration, and every sentence of every description backed by a value of the page, a result on the page or a
   linked page, or a classical theorem stated as such with a verified reference.
8. **Finishing pass:** a clean Lean build (`rm -rf lean/.lake/build`, then `lake build`), `lake lint`, `content
   check`, the full `pytest`, `site build --strict`; fix what they find.
9. **Push and confirm CI**: push `main` and check that the Checks and Pages workflows pass.

The grid-completion phase has run without a sign-off on each batch: the coordinator announces the batch's
contents and proceeds, and the owner gives feedback from the published site.

## Working conditions for a worker

- Scaffold a new space with `uv run tools/new_space.py <id> --name "…" --pibase S… --book N` (always give `--book`
  explicitly, `--book ''` for none: otherwise the tool fills it from the crosswalk, which is wrong for some
  spaces), and check every cross-id it writes.
- Every asserted value is a named Lean statement of the property's content expression, `status: lean` with
  `lean: <declaration>` (or `lean: instance`). Keep every Lean type a named `def`.
- **Assert the minimal set**: start from `remaining <id>`'s suggestion and edit it to the natural facts; prefer the
  strongest natural negative fact; record a secondary fact where it factors a proof; never store a derived value;
  a general argument is a theorem, not part of a value proof.
- **Before handing back**, run `new_space.py <id> --check` for each row, and **run the real generator on a scratch
  copy** of `content/` with the staged records added, adding imports of the worker's `Wip` modules, and build its
  output; then delete the scratch file. The statement shapes the generator writes (universes, binders, how a
  condition is bound) have broken hand-tested code before. The recipe is in any batch-3 parcel brief.
- Lean: no errors, no warnings, no `sorry`, standard axioms only, Mathlib style, every declaration documented.
  Another worker's build may hold the lake lock for a while: wait.
- **Hand-back**: rows finished; for each, the values asserted with their declarations, facts and results; what
  differs from the brief or the sources and why (with the argument); cells that resisted and where they stand;
  staged theory used; anything the integrator must do in shared files; every file created or changed.

## Lessons

- **Mark claims as verified or expected.** Planning errors have been as common as the sources' errors: batch 2's
  plan was wrong three times about structure. A brief is a claim too: a worker checks every *expected* structural
  claim before building on it, proves every value, and reports a value that is false with the argument rather
  than forcing it.
- **Descriptions say only what is proved or linked.** The independent checks found no error in any Lean-backed
  statement but several false or unsupported sentences in page descriptions. A description may state only the
  page's own values, its results, results on linked pages, and classical homeomorphisms stated as such with a
  verified reference: no claim that two spaces are not homeomorphic unless a result proves it, and no "unlike X"
  comparison that is not a pair of proved values.
- **Run the real generator** on a scratch copy before handing back (above).
- **Keep a notebook.** A long-running worker keeps a short notebook under `work/<batch>-<parcel>/` (gitignored):
  the plan, decisions, and a progress log appended after each step, so that it can be resumed after an
  interruption. Ask workers for concrete deliverables in stages (results, lemmas, constructions, a short status
  file), saved as they are obtained, rather than one write-up at the end: a worker that only reports at the end
  can lose everything. Do not ask a worker to write out its private reasoning; ask for results.
- **When workers run in parallel, no worker commits.** Only the coordinator commits, with explicit paths, checking
  `git diff --cached --stat` first: `git commit` without paths commits everything staged, including renames
  another worker staged with `git mv`.
- **If a worker goes quiet**, check only for its output files and whether it is still running. If a safety system
  stops a worker, pass that on to the owner rather than retrying the same task reworded or doing it some other way.
- **Briefs for hard problems expect success.** For an open question or a difficult proof, state the goal as solving
  it, invite bold approaches, and ask for candidates with their soft spots identified; put the rigour in the
  separate checking step (an independent checker, Lean), not in warnings to the solver. (Transcription and
  extraction tasks are different: there "record what is printed, do not guess" is the point.)
- **Integration is serial.** Shared files (the library root, `lean/README.md`, the generated files,
  `content/property-order.yaml`, `differences.yaml`, `conditions.yaml`) and new general theorems are where
  parallel work collides.
- **Build contention.** `lake build` in one checkout by several agents is the practical bottleneck; workers build
  only their own modules, and the integrator does the clean full build.
