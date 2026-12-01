# Remaining database analysis of the sparse Misra limit

The original sparse limit is still part of S04. Its disconnectedness theorem and the separate connected all-pairs alternative do not amount to a complete database entry for the sparse construction.

## Established evidence

`Spaces/MisraSparseLimit.lean` defines the finite-stage recursion and quotient limit with an injective ordinal parameter e. It proves that the finite stages are Hausdorff P-spaces, the limit is a P-space, and the limit admits a continuous Boolean map taking different values on two explicitly specified initial points. In particular the limit is nonempty, nontrivial and not preconnected. The full limit's Hausdorffness and embedding properties have not yet been proved in that module.

## Required construction work

1. Fix the intended database presentation. A family indexed by an injective e may be useful, but it must not obscure the source's specific increasing enumeration of countable limit ordinals. Supply a concrete source-faithful witness or prove the necessary equivalence of presentations. Do not assume that all injections give homeomorphic spaces.
2. Prove compatibility, continuity and closed embeddings of the stage maps, and Hausdorffness of the limit. The attachment-level closed embedding and disjoint open extension lemmas already apply to arbitrary pair systems. The all-pairs limit proof gives a route, but its hard-coded stage type cannot simply be reused as an instance.
3. Prove the cardinal bounds from the copy-index recursion and stage injections. The expectation is cardinality aleph one; this is not yet a theorem for the sparse limit.
4. Derive a fresh full-property worklist from the database after the preceding facts are proved. Add no unknown/open cells merely to bypass proof obligations.

## Approaches to test, not settled properties

- The point-finite attachment lemmas already handle arbitrary attachment maps. Birth-stage pieces should yield metacompactness once the limit extension and trace machinery is available. Retain the distinction between a point-finite indexed family and its range of distinct subsets.
- The closed initial E₀ should obstruct Urysohn separation and countable paracompactness. Both require the actual limit embedding theorem first.
- An uncountable disjoint initial family should remain disjoint under tail extension, giving a ccc obstruction without assuming ccc is hereditary.
- The diagonal-copy arguments from the all-pairs limit cannot be copied verbatim: arbitrary sparse points need not have a diagonal attachment. Investigate the successor edge from each eligible non-apex point and density of the successive fresh parts. This matters for nowhere dense stages, category, semiregularity and local connectedness.
- The invariant-orbit construction may supply countably many distinct clopen initial supports and an unbounded continuous real function that extends through the sparse iteration. The current Boolean theorem alone does not prove failure of pseudocompactness.

Keep the source discrepancy theorem's statement precise and the printed claim unchanged in source-evidence metadata. Any additional profile statements need their own proofs. The remaining 34-space/family and 27-theorem-package objective is unchanged.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
