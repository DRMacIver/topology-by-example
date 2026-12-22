# Working method

Part of the agent guide; start at [`AGENTS.md`](../../AGENTS.md), which states the method in brief. This file
gives the detail: how a batch of work (a study, a batch of grid rows) has been run, and the lessons learned. The
examples to copy are `notes/grid-completion/batch-3/` (`research.md`, `parcels/*.md`, `handbacks/summary.md`)
and the batch-2 and batch-1 directories beside it.

## Current programme

The owner's current priority is study completion through mechanical automation
(2 December 2026). Follow [the unified plan](../../plans/unified-completion.md):
one coordinating session, a resumable study-update workflow, and substantial
parcels selected from ranked study obligations. Begin with one automation parcel
and bounded independent review; add workers for concrete independent deliverables,
up to three alongside the coordinator. Historical book/literature lanes are no
longer standing assignments.

Scripts own repeated enumeration, propagation, proof export and reporting. Agent
briefs carry only the relevant interfaces, target IDs, file ownership, effort
limit and acceptance checks. Read historical requirements on demand, keep one
batch record and return compact deltas with artifact links. Measure checked study
gains and recurring cost, including token use when available; do not create a
new handoff cycle for every supporting lemma. The pipeline below governs actual
mathematical/content integration, with checks selected by changed inputs.

## Parcel size and validation ownership

A parcel delivers a complete construction with its property profile, a coherent theorem
package, or a usable tooling feature. Supporting lemmas belong to that parcel; they are
not new integration milestones. The coordinator records one owner for each shared lemma
and interface before dispatch. A worker checks existing canonical declarations and the
other active parcels before developing a foundation. Cross-parcel needs go to the
coordinator, who either exposes the existing interface or assigns it to one owner.

Workers build their changed module endpoints and run only relevant focused checks. One
check of the original claims against the compiled modules covers the complete parcel. The coordinator owns the
global gates and applies the [change matrix](../../plans/unified-completion.md#study-workflow-and-validation-budget):
one full pytest for a completed executable/content batch; one incremental own-library `lake build --wfail`
and lint when Lean inputs changed (a clean build only as `lean.md` says); inventory/certificate checks only for relevant
mathematical changes. Default pytest already covers content validation, study replay and strict/draft site builds, so do not repeat those standalone checks on the
same inputs. Preserve Lean caches during development and reuse successful clean evidence
for identical Lean inputs. Documentation-only changes do not trigger executable checks.
Record commands, relevant input fingerprints, results and log locations. Rerun affected
checks only when new changes, failures or unresolved concerns justify it. A short proof
checkpoint does not trigger the full gates. Poll the existing
job rather than starting another. Before a finishing gate, freeze the reviewed
canonical inputs and wait for active targeted builds. A shared build lock excludes
worker endpoint builds during the clean build and global lint. Workers may write
owned Wip proofs and research while those run; their focused builds can resume
after the clean gate releases the lock, while Python and isolated standalone
certificates finish. Do not hold that lock through the whole certificate compile,
and do not mutate frozen canonical inputs. Never clean shared output while a
worker uses it. Returning parcels join the next integration batch.

At promotion, remove superseded staging and Wip implementation copies and redirect live
references to their canonical locations. Preserve research, source audits, hand-backs and
unfinished proofs. Git history preserves earlier implementations. A staged copy of an
already integrated space must not remain an apparent unfinished work item.

## Integration pipeline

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
3. **Parallel workers.** Mathematical workers write only under `staging/` (`staging/spaces/<id>/`, `staging/families/<id>/`,
   `staging/theory/<parcel>/`) and in its own `lean/TopologyByExample/Wip/<Name>.lean`, builds only its own modules
   (`lake build TopologyByExample.Wip.<Name>`), and **never runs a state-changing git command** (no commit, add,
   stash, reset or checkout). Shared and generated files (`content/`, `data/`, the library root,
   `lean/TopologyByExample.lean`, `lean/README.md`) are left to the integrator; what they need goes in the
   hand-back. Tooling workers may edit an explicit coordinator-assigned list of source,
   template and test paths; this exception does not grant ownership of shared content or generated files.
4. **Commit each returned parcel.** The coordinator commits each coherent parcel's files as it hands back, with explicit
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
8. **Finishing pass:** apply the change matrix above to the frozen integrated inputs.
   For a mathematical content batch this normally means one `lake build --wfail` and lint (see `lean.md` for when a clean build is still needed),
   plus one default full pytest (including content, generators and strict/draft site).
   Reuse unaffected evidence and fix and rerun affected failures; do not repeat the same checks through other commands.
9. **Land and continue:** after local verification, push the branch and open a draft pull request
   (`gh pr create --draft`), prepared as [`pull-requests.md`](pull-requests.md) describes. Do **not** use `gh pr merge --auto`: branch protection on `main` is disabled,
   so `--auto` merges immediately without waiting for CI. Record the pull request and
   Checks/Pages run links, release the freeze, and continue the next ready parcel immediately.
   Check CI at natural coordinator checkpoints (never with a blocking watch or an idle polling
   loop). When all Checks pass, mark the pull request ready, report that and leave it open. Merge it
   (`gh pr merge <PR> --merge`, or `--squash`/`--rebase` as appropriate) only if the owner has
   explicitly asked for that. Investigate failures while unrelated work continues; pause only dependent
   integration.
   Report the last observed result, including pending at handoff, without waiting to do more
   goal work. Keep plan-only follow-ups for the next substantial push.

The grid-completion phase has run without a sign-off on each batch: the coordinator announces the batch's
contents and proceeds, and the owner gives feedback from the published site.

## Working conditions for a worker

- Scaffold a new space with `uv run tools/new_space.py <id> --name "…" --pibase S… --book N` (always give `--book`
  explicitly, `--book ''` for none: otherwise the tool fills it from the crosswalk, which is wrong for some
  spaces), and check every cross-id it writes.
- Every asserted value is a named Lean statement of the property's content expression, `status: lean` with
  `lean: <declaration>` (or `lean: instance`). Keep every Lean type a named `def`.
- **Assert the natural facts**: start from `remaining <id>`'s suggestion and edit it to the natural facts; prefer the
  strongest natural negative fact; record a secondary fact where it factors a proof; do not add a value whose only proof is an implication from
  another value (a derivable value with its own direct proof may stay);
  a general argument is a theorem, not part of a value proof.
- **Before handing back**, run `new_space.py <id> --check` for each row and build the staged
  Lean modules. Use `catalogue.run_checks` on the original claims with the compiled `Wip` modules
  as additional imports. Check the universes, binders and conditions recorded for each claim.
- Lean: no errors, no warnings, no `sorry`, standard axioms only, Mathlib style, every declaration documented.
  Coordinate build use with the coordinator; do not start competing full builds or clear caches.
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
- **Check the staged claims** against the compiled modules before handing back.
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
  only their own modules, and the integrator does the full build.
