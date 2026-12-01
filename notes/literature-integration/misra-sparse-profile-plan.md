# Remaining database analysis of the sparse Misra limit

The original sparse limit is still part of S04. Its disconnectedness theorem and the separate connected all-pairs alternative do not amount to a complete database entry for the sparse construction.

## Established evidence

`Spaces/MisraSparseLimit.lean` defines the finite-stage recursion and quotient limit with an injective ordinal parameter e. It proves that the finite stages are Hausdorff P-spaces, the limit is a P-space, and the limit admits a continuous Boolean map taking different values on two explicitly specified initial points. In particular the limit is nonempty, nontrivial and not preconnected. The additional standalone modules `Wip/MisraSparseTopology.lean` and `Wip/MisraSparseCardinality.lean` now prove Hausdorffness of the limit, closed embeddings of every finite stage, and cardinality aleph one. They also prove failure of Urysohn separation, countable paracompactness, countable compactness and the countable chain condition. These results hold for every ordinal map e, without injectivity. `Wip/MisraSparseMetacompactness.lean` additionally proves metacompactness, while `Wip/MisraSparseCategory.lean` proves that all stage images are nowhere dense and the limit is meagre. `Wip/MisraSparseMaps.lean` extends continuous maps to arbitrary target spaces through the recursion. `Wip/MisraSparseUnbounded.lean` constructs, for injective e, a continuous real function taking every natural-number value and proves failure of pseudocompactness. These modules are not yet promoted to the published library or a database space.

The edge-orientation mismatch has been corrected: the true (successor) branch preserves the endpoint order and the false (enumeration) branch reverses it. Four explicit endpoint lemmas record the resulting ordered pairs. All standalone sparse proofs rebuild against this definition.

## Required construction work

1. Use the now-proved concrete presentation `MisraSparse.EnumeratedLimit`, with the nonzero-limit convention explicit. `Wip/MisraLimitEnumeration.lean` defines e(α)=ω·(1+α), proves strict monotonicity, countability, exact range equal to the nonzero countable limit ordinals, and both inverse-index identities. Its `printedTargets_limitIndex` theorem checks the source pair (γ,i(γ)) directly. No equivalence among arbitrary injective parameters is claimed. `Wip/MisraEnumeratedLimit.lean` specializes the established results to this type.
2. Promote the proved compatibility, continuity, closed stage embeddings and Hausdorffness together with the remaining profile. The sparse proofs use the actual attachment maps and copy indices.
3. Promote the proved cardinal bounds: each copy-index set has size at most aleph one, each stage has size exactly aleph one, and the countable-stage quotient has size exactly aleph one.
4. Complete the fresh worklist: local connectedness, semiregularity and total disconnectedness remain. Unconditional implication closure over the current database, seeded with the proved sparse properties and the existing consequences of cardinality aleph one, settles the other 54 main properties in each of the CH and not-CH cases, without contradiction. This was an exploratory deduction calculation, not a generated content proof: the actual records and generated assertions still need integration. Add no unknown/open cells merely to bypass proof obligations.

## Approaches to test, not settled properties

- Semiregularity, local connectedness and total disconnectedness remain to be analysed. The new category proof establishes density of designated-copy cells in each stage and nowhere dense stage images. It uses the successor edge whose false endpoint is the chosen cell, so it requires no diagonal attachment or injectivity hypothesis. Do not assume that this alone settles semiregularity or local connectedness.

Keep the source discrepancy theorem's statement precise and the printed claim unchanged in source-evidence metadata. Any additional profile statements need their own proofs. The remaining 34-space/family and 27-theorem-package objective is unchanged.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
