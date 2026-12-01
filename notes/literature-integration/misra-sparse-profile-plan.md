# Remaining database analysis of the sparse Misra limit

The original sparse limit is still part of S04. Its disconnectedness theorem and the separate connected all-pairs alternative do not amount to a complete database entry for the sparse construction.

## Established evidence

`Spaces/MisraSparseLimit.lean` defines the finite-stage recursion and quotient limit with an injective ordinal parameter e. It proves that the finite stages are Hausdorff P-spaces, the limit is a P-space, and the limit admits a continuous Boolean map taking different values on two explicitly specified initial points. In particular the limit is nonempty, nontrivial and not preconnected. The additional standalone modules `Wip/MisraSparseTopology.lean` and `Wip/MisraSparseCardinality.lean` now prove Hausdorffness of the limit, closed embeddings of every finite stage, and cardinality aleph one. They also prove failure of Urysohn separation, countable paracompactness, countable compactness and the countable chain condition. These results hold for every ordinal map e, without injectivity. `Wip/MisraSparseMetacompactness.lean` additionally proves metacompactness, while `Wip/MisraSparseCategory.lean` proves that all stage images are nowhere dense and the limit is meagre. `Wip/MisraSparseMaps.lean` extends continuous maps to arbitrary target spaces through the recursion. `Wip/MisraSparseUnbounded.lean` constructs, for injective e, a continuous real function taking every natural-number value and proves failure of pseudocompactness. These modules are not yet promoted to the published library or a database space.

## Required construction work

1. Reconcile the edge-orientation implementation and its comment before promotion. In `targets`, the Boolean true branch is successor and false is enumeration; the current `printedTargets` flips true, despite its comment saying it flips enumeration. Endpoint-agreement obstructions survive this reversal, but the source-correspondence claim needs a corrected definition (and rebuilt dependents), or an explicit equivalence proof. The category proof currently uses the false endpoint of the false branch; if the definition is corrected, use the true successor branch instead. Then fix the intended database presentation. A family indexed by an injective e may be useful, but it must not obscure the source's specific increasing enumeration of countable limit ordinals. Supply a concrete source-faithful witness or prove the necessary equivalence of presentations. Do not assume that all injections give homeomorphic spaces.
2. Promote the proved compatibility, continuity, closed stage embeddings and Hausdorffness together with the remaining profile. The sparse proofs use the actual attachment maps and copy indices.
3. Promote the proved cardinal bounds: each copy-index set has size at most aleph one, each stage has size exactly aleph one, and the countable-stage quotient has size exactly aleph one.
4. Derive a fresh full-property worklist from the database after the preceding facts are proved. Add no unknown/open cells merely to bypass proof obligations.

## Approaches to test, not settled properties

- Semiregularity and local connectedness remain to be analysed. The new category proof establishes density of designated-copy cells in each stage and nowhere dense stage images. It uses the enumeration edge whose false endpoint is the chosen cell, so it requires no diagonal attachment or injectivity hypothesis. Do not assume that this alone settles semiregularity or local connectedness.

Keep the source discrepancy theorem's statement precise and the printed claim unchanged in source-evidence metadata. Any additional profile statements need their own proofs. The remaining 34-space/family and 27-theorem-package objective is unchanged.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
