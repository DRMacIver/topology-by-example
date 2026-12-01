# Complete the 28-property connectedness, separation and covering study

> Historical handoff, superseded for execution by [the unified completion
> plan](unified-completion.md), 1 December 2026. Requirements and checkpoint
> evidence below are retained. Old pause, worktree and publication instructions
> describe the former session; current ownership and priorities are unified.

Status: paused at the owner's request; this is a handoff, not a completed study.
The owner requested that the current work and this plan be merged into main.

## Objective and fixed scope

For each assignment to the 28 properties, establish a realizing space or a
nonexistence theorem, or explicitly identify and document the remaining question
and any set-theoretic dependence. The final study needs a checked classification
and a usable published presentation; an enumeration of database gaps alone does
not complete it.

The authoritative ordered property list and source exclusions are in
[`study.yaml`](../notes/connectedness-separation-study/study.yaml). The properties
are T0, T1, T2, Urysohn, functionally Hausdorff, regular, completely regular,
normal, completely normal, perfectly normal, connected, path connected, arc
connected, locally connected, locally path connected, locally arc connected,
biconnected, having a dispersion point, strongly connected, totally path
disconnected, totally disconnected, totally separated, zero dimensional,
scattered, discrete, metrizable, completely metrizable and countably metacompact.
Do not shrink the vocabulary to finish the study. Empty spaces are included;
connectedness means preconnectedness, and arcs use the project's injective-path
definition. Extra properties may be used inside proofs without expanding the
study vocabulary.

Use canonical Lean-verified ZFC results for unconditional conclusions. The pinned
π-Base snapshot, including unimported examples and theorems, supplies research
leads and a separate source-assisted comparison. Its claims are not proofs.
The excluded Miller and Luzin source examples must not become unconditional
witnesses without auditing their assumptions. Keep CH and other extra axioms
explicit, including the newly integrated Novak nonnormality theorem.

## Verified checkpoint

After integrating main through `88beb94b` (Novak space), the inventory has:

- 1,077 canonical candidate full assignments; source-assisted candidate cover agrees.
- 395 distinct verified full assignments, hence 682 candidates without a listed witness.
- 123 canonical minimal unresolved triples and 112 source-assisted triples.
- 109 canonical named-space patterns and 110 source-assisted named-space patterns.
- An uncapped depth-one construction search evaluating 62,221 constructions and
  retaining 8,010 witnesses, together with the saved deeper recipes.

The generated candidate-cover, witness-row and combined-classification modules
have all been checked in Lean. They prove the numerical bound 395–1,077.
Generated certificate sources and compiled artifacts live under the ignored
`work/connectedness-separation-study/bundle-norm-extension/`; regenerate them
with the tracked tools instead of relying on that directory surviving a move.
The Novak re-enumeration did not change the counts. Database-unresolved does not
mean open in the literature, and the upper bound is not a realizability claim.

Canonical additions already integrated include the complete dyadic Erdős space,
its complete dispersion-point extension, a collapsed nonmetrizable dispersion
space, the Erdős norm-graph extension, the continuum real power and other
construction witnesses. The complete-metrizable locally-connected implies
locally-path-connected theorem, Hausdorff path-to-arc results and scattered
metrizable-space results are integrated. The detailed progression and proof
references are in [`research.md`](../notes/connectedness-separation-study/research.md).

## Handoff validation and retained artifacts

The final checkpoint passes a clean `lake build --wfail`, an explicit rebuild and
separate proof audit of the new Wip construction, `lake lint`, content validation,
both generator freshness checks, strict site build and pytest (708 passed,
one optional π-Base-clone check skipped). Main's concurrent book-space handoff
is retained in `plans/remaining-book-spaces.md`.

Before deleting the study worktree, the checked norm-extension certificate bundle,
current inventories, audit files and logs were copied to the main checkout's
ignored `work/connectedness-separation-study/` directory. These are convenient
local evidence; the tracked tools and inputs remain the reproducible source.

## Immediate unfinished construction

The latest work is deliberately outside the published inventory:

- `lean/TopologyByExample/Wip/DenseOpenRefinement.lean`: adjoining a dense open
  set preserves clopen sets and connectedness; a boundary point in that set
  obstructs regularity. It also proves neighbourhood formulas, equality of the
  induced topology on the adjoined set, and metacompactness preservation when
  every original subspace is metacompact.
- `lean/TopologyByExample/Wip/RefinementSequence.lean`: a countable convergent set
  omitting its limit, with dense complement and closed union with its limit,
  exists at every point of a first-countable perfect Hausdorff Baire space.
- `lean/TopologyByExample/Wip/RefinedErdosInfinity.lean`: the complete Erdős
  dispersion space refined by making such a set's complement open. Proved:
  functionally Hausdorff, connected, second countable, dispersion point,
  metacompact, cardinality continuum, nonregular and not sigma compact.

These modules compile without warnings; the core declarations have separate
standard-axiom audits. There are no proof placeholders in this new construction.
It is not counted among the 395 and has no canonical content page yet.

Next steps for this construction:

1. Determine its remaining main-property values using the deduction tool and
   prove the missing values. In particular, Baire is expected but not yet proved:
   the complement of the countable set is a dense G-delta in the original Baire
   space, its induced topology is unchanged, and a dense Baire subspace makes
   the whole space Baire. Relevant existing results include
   `Set.Countable.isGδ_compl`, `IsGδ.baireSpace_of_dense`,
   `induced_open_refinement_self` and `baireSpace_of_dense`.
2. Scaffold and validate the space under staging, independently check the prose
   against the proofs, and settle every main-property grid cell before promotion.
3. Move the three modules to their canonical locations, update imports and the
   Lean module catalogue, regenerate content checks, and run all integration gates.
4. Recompute full-pattern and minimal-triple coverage, then regenerate and check
   the certificate. Do not estimate the coverage gain from its partial signature.

## Remaining mathematical work

Recompute the frontier from the current main rather than treating old counts as
fixed. Prioritize unresolved triples and constructions that realize multiple full
patterns. For each candidate, distinguish an existing literature result, a
missing implication, an available example not yet formalized, a conditional
example and a question whose status needs research. Record checked references
and assumptions; never describe a result or question as new.

The normal/non-countably-metacompact combinations include difficult Dowker-type
work. Scattered covering counterexamples and non-Hausdorff local arc/path
combinations also remain. These are research leads, not assertions that a
particular construction settles every associated pattern. Existing notes discuss
some conditional or technically expensive examples; audit the relevant definition
(e.g. zero dimensional versus strongly zero dimensional) before using them.

Continue alternating theorem closure and witness construction. The saved recipes
in `notes/connectedness-separation-study/depth-two-witnesses.txt` are inputs to
reverification, not independent proof certificates. Keep source-assisted results
separate from canonical coverage. Integrate useful work from other sessions
without overwriting their uncommitted files.

## Reproduction and final publication work

From the repository root, with the project Python environment available:

```sh
uv run tools/study_inventory.py --spec notes/connectedness-separation-study/study.yaml --output work/connectedness-separation-study/current.json --max-depth 1 --max-nodes 100000 --frontier-size 3
uv run tools/study_certificate_bundle.py --spec notes/connectedness-separation-study/study.yaml --inventory work/connectedness-separation-study/current.json --output-dir work/connectedness-separation-study/current-bundle
```

Compile `CandidateCoverage.lean` and `AllWitnessRows.lean` with `lake env lean`,
retaining their `.olean` files alongside their sources; add that directory to
`LEAN_PATH` and compile `StudyClassification.lean` afterwards. These checks can
be slow: retain live process handles and poll them rather than starting duplicate
jobs. The bundle manifest describes inputs, not successful verification.

The generic sparse framework and generator are implemented, but the finished
study still needs a canonical study record, stable generated certificate modules,
site integration and a presentation of resolved, conditional and documented
unresolved rows. Do not imply that the existing six-property publication path
already supports this study merely because the sparse research certificate works.

Completion requires checking every remaining candidate against a proved witness,
a proved obstruction or an explicitly documented unresolved/independent question;
checking the final classification in Lean; verifying the published result and all
links; and running the repository's full gates. These include a clean library
`lake build --wfail`, `lake lint`, content validation, generator freshness checks,
the Python suite and a strict site build. Additional `Wip/` files must be built
explicitly because the root library does not import them. Update the roadmap and
this plan with actual evidence. The goal must remain paused unless the owner
resumes it; this merge does not establish completion.

This plan was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
