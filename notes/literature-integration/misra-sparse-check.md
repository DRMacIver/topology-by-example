# Sparse Misra limit: source correspondence and proof audit

## Source rechecked

The page images of Misra (1972), pp. 359–360, were reread after the all-pairs integration. On p. 359 the family used for the next attachments consists of the copies in the preceding fresh part, with their non-apex strands. The next fresh family is again exactly the copies just attached. The limit is the inductive limit of the canonical bonding maps; p. 360 identifies its topology with the weak topology of the sum. The printed connectedness proof asserts that continuous real maps become constant on each preceding stage.

`Spaces/MisraSparseLimit.lean` now models this full recursion, not only its first step. `Layer` stores a carrier with topology and the canonical maps of its designated copies. Initially there is one E₀. A successor attaches along the strand pairs in those copies and remembers only the new copies. `Edge` records a strand, edge type and ordinal parameter. `printedTargets` restores the source orientation of enumeration edges: (e(β),β), rather than the reversed (β,e(β)) used in the first-stage invariant-set proof. Successor edges keep (β,β+1). Taking e to be the injective increasing enumeration of countable limit ordinals gives the displayed source pairs (γ,i(γ)). The theorem allows any injection; no order, cofinality or surjectivity assumption is needed for the obstruction.

The carrier of the limit is the quotient of the disjoint union of finite stages by the bonding relations, with the final topology. No assertion about injectivity of stage maps or Hausdorffness of the limit is needed to construct the obstruction. The finite stages are also proved Hausdorff P-spaces, and quotient permanence proves the limit is a P-space.

## Separate mathematical check

The initial section is the Boolean indicator of a countable clopen cell set in one fixed sheet and row, with column indices invariant in both directions under successor and e. The existing orbit theorem explicitly proves this invariance. Reversing the enumeration edges leaves endpoint agreement unchanged. Other cell strands and the strand of row points miss this set, and the two initial values are witnessed explicitly at a cell and an apex.

A `Section` contains a continuous function and agreement at the exact next-stage pairs; it does not assume constancy on the whole old stage. Its successor extends constantly on each new E₀ copy. All later attachment pairs lie inside one of those copies, so the successor satisfies the next agreement condition. Compatible sections descend by the quotient eliminator, and continuity follows from continuity on every summand. The two initial values survive by reduction of that eliminator. Hence even if stage maps had collapsed some other points, these two particular images could not coincide. Their different Boolean values contradict preconnectedness by the standard continuous-image theorem for discrete targets.

The proof makes no inference from the connected all-pairs alternative and does not assume that the source's claimed induction step holds. It gives a full-limit obstruction for the explicitly stated sparse pattern. No novelty claim or upstream contact is made.

## Status

The standalone module builds successfully without warnings, with complete proofs of a nonconstant continuous Boolean map and failure of preconnectedness and connectedness. The theorem page is promoted to `content/theorems/misra-sparse-limit-disconnected.md`; its statement defines the entire indexed pattern so readers need not infer it from the name alone. Imported axiom checks pass with only `propext`, `Classical.choice` and `Quot.sound`; the P-space instance also synthesizes in the import check. Staged content validation passes. The actual generated content assertions compiled successfully with the staged module added to the import list. Canonical integration gates passed: clean Lean build without warnings, lint, content validation, both generator freshness checks, all 658 Python tests and strict site build (1,556 pages). The new theorem’s proof link and source note resolve and render correctly; 492 local links, including all 26 proof links, were checked across the four related pages. The database has 221 spaces and 816 theorems, with the same seven open cells and 72 pinned source differences. No merge, push or upstream contact was performed. The all-pairs alternative remains a distinct, already integrated space. The remaining construction and proof obligations are recorded in `misra-sparse-profile-plan.md`. S04 remains in progress because the original sparse limit has not yet been entered as a fully analysed database space or family. The integrated all-pairs alternative and this discrepancy theorem do not substitute for that remaining space analysis.

## Further standalone profile checkpoint

`Wip/MisraSparseTopology.lean` and `Wip/MisraSparseCardinality.lean` now establish the closed finite-stage embeddings, Hausdorffness, cardinality aleph one, and failures of Urysohn separation, countable paracompactness, countable compactness and ccc. These hold for any ordinal parameter map, independently of the injectivity used for disconnectedness.

In a separate mathematical review, the open-set construction was checked to use the actual sparse attachment at each successor. Its threads have matching traces, and disjointness survives both forward extension and backward preimage. Moving two representatives to a common finite stage therefore gives Hausdorff separation. Exact preimages of stage ranges prove closedness. Cardinal upper bounds count the sparse designated copies recursively, then bound the countable disjoint union; the initial embedding supplies the lower bound. The ccc obstruction extends uncountably many disjoint initial cell singletons, rather than assuming ccc is hereditary. The remaining negative properties use either the proved closed initial embedding or finiteness of countably compact Hausdorff P-spaces.

The standalone target builds with `--wfail`; environment lint passes for both modules. An import check synthesizes the Hausdorff instance and checks the six principal theorem declarations: only `propext`, `Classical.choice` and `Quot.sound` occur. This is a staged proof checkpoint, not a new published space or a repeat of the full integration gates. The remaining database analysis is unchanged in scope.

## Covering and category checkpoint

Two further standalone modules prove metacompactness and meagreness of the sparse limit for every ordinal map e. Both targets build with `--wfail` and pass their environment linters. An import check verifies the metacompactness instance, meagreness theorem and nowhere dense stage theorem with only the standard three axioms.

A separate review of the covering argument checks point finiteness at two levels. Tail extension preserves finite index support at each point. Birth pieces at positive stages avoid the preceding stage, so a point represented at stage m meets only families born at stages at most m. Intersecting those pieces with chosen cover members preserves point finiteness and still covers every centre. Passing from indices to distinct subsets uses a finite-image argument.

The category proof does not use all-pairs diagonal attachments. Inductively every nonempty open stage subset contains a cell in a designated copy. An enumeration edge has that cell as its false endpoint, and an open neighbourhood of the attached apex contains a fresh cell. Thus every open subset meeting the old stage also meets its complement at the next stage. The exact stage-range preimage theorem then gives empty interior of every stage image in the limit. Those images are already closed and cover the limit countably, proving meagreness. No property of e beyond its type is assumed.

These remain staged proofs, not a completed sparse database entry. The source-specific enumeration and the remaining property analysis are still required.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
