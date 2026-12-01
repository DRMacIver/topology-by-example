# Sparse Misra limit: source correspondence and proof audit

## Source rechecked

The page images of Misra (1972), pp. 359–360, were reread after the all-pairs integration. On p. 359 the family used for the next attachments consists of the copies in the preceding fresh part, with their non-apex strands. The next fresh family is again exactly the copies just attached. The limit is the inductive limit of the canonical bonding maps; p. 360 identifies its topology with the weak topology of the sum. The printed connectedness proof asserts that continuous real maps become constant on each preceding stage.

`Wip/MisraSparseLimit.lean` now models this full recursion, not only its first step. `Layer` stores a carrier with topology and the canonical maps of its designated copies. Initially there is one E₀. A successor attaches along the strand pairs in those copies and remembers only the new copies. `Edge` records a strand, edge type and ordinal parameter. `printedTargets` restores the source orientation of enumeration edges: (e(β),β), rather than the reversed (β,e(β)) used in the first-stage invariant-set proof. Successor edges keep (β,β+1). Taking e to be the injective increasing enumeration of countable limit ordinals gives the displayed source pairs (γ,i(γ)). The theorem allows any injection; no order, cofinality or surjectivity assumption is needed for the obstruction.

The carrier of the limit is the quotient of the disjoint union of finite stages by the bonding relations, with the final topology. No assertion about injectivity of stage maps or Hausdorffness of the limit is needed to construct the obstruction. The finite stages are also proved Hausdorff P-spaces, and quotient permanence proves the limit is a P-space.

## Separate mathematical check

The initial section is the Boolean indicator of a countable clopen cell set in one fixed sheet and row, with column indices invariant in both directions under successor and e. The existing orbit theorem explicitly proves this invariance. Reversing the enumeration edges leaves endpoint agreement unchanged. Other cell strands and the strand of row points miss this set, and the two initial values are witnessed explicitly at a cell and an apex.

A `Section` contains a continuous function and agreement at the exact next-stage pairs; it does not assume constancy on the whole old stage. Its successor extends constantly on each new E₀ copy. All later attachment pairs lie inside one of those copies, so the successor satisfies the next agreement condition. Compatible sections descend by the quotient eliminator, and continuity follows from continuity on every summand. The two initial values survive by reduction of that eliminator. Hence even if stage maps had collapsed some other points, these two particular images could not coincide. Their different Boolean values contradict preconnectedness by the standard continuous-image theorem for discrete targets.

The proof makes no inference from the connected all-pairs alternative and does not assume that the source's claimed induction step holds. It gives a full-limit obstruction for the explicitly stated sparse pattern. No novelty claim or upstream contact is made.

## Status

The standalone module builds successfully without warnings, with complete proofs of a nonconstant continuous Boolean map and failure of preconnectedness and connectedness. The theorem page is staged under `staging/theory/misra-sparse/`; its statement defines the entire indexed pattern so readers need not infer it from the name alone. Imported axiom checks pass with only `propext`, `Classical.choice` and `Quot.sound`; the P-space instance also synthesizes in the import check. Staged content validation passes. The actual generated content assertions compiled successfully with the staged module added to the import list. Canonical integration gates remain. The all-pairs alternative remains a distinct, already integrated space. S04 remains in progress until the source-discrepancy record and its public theorem complete integration.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
