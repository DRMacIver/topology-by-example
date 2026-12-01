# Realcompactness and a compact factor: verification

This parcel implements T04 and T05. The scope remains the full literature shortlist. Reference copies stay in the main repository; all implementation and checks are in the task worktree.

## Checked source passages

Gillman–Jerison's title and copyright pages identify the original 1960 Van Nostrand edition. Section 5.9 gives compactness equivalent to realcompactness plus pseudocompactness in the source's completely regular Hausdorff setting. Theorems 8.10 and 8.11 give closed-subspace and arbitrary-product permanence. Theorem 9.14 gives the pseudocompact product theorem with a compact factor. Section 11.3 defines the evaluation embedding; the closed-embedding characterization of realcompactness is Theorem 11.12. The shortlist and execution ledger have been corrected to use that latter locator.

A second citation correction concerns the preceding P-space parcel: the regularity result is Proposition 3.2 followed by a zero-dimensionality corollary, rather than a theorem numbered 3.2. Its mathematical statement and proof are unchanged.

## Definition and proof audit

`RealcompactSpace X` means that the canonical evaluation map from `X` to the product of real lines indexed by `C(X, ℝ)` is a closed embedding. This avoids a choice of an external index universe in the class. The theorem `realcompactSpace_iff_exists_closedEmbedding` proves the closed-power definition used on the property page; `RealcompactSpace.of_isClosedEmbedding` allows an index type in any universe. No algebraic ideal characterization is asserted as formalized.

The following comparisons were performed in a separate pass after writing the pages:

| Record | Exact formal statement and exposition check |
|---|---|
| `product-pseudocompact-compact-factor` | Both orders of the factors, with no separation hypotheses. The norm of the curried real function is continuous because the second factor is compact. Its upper bound supplies both upper and lower bounds for the original function. The finite-cover continuity argument in the prose justifies the same norm bound; empty factors are covered. |
| `realcompact-evaluation-criterion` | The canonical closed-embedding property is equivalent to existence of a closed embedding into a real power. The formal proof cancels a continuous factor from a proper composite into a Hausdorff intermediate space. The prose checks the same closedness directly by separating a point outside the evaluation image. Injectivity and the induced topology follow from the factorization of the given embedding. |
| `realcompact-closed-subspaces` | A closed subset, with its subspace topology, of a realcompact space is realcompact. The restriction of the closed embedding has closed image. |
| `realcompact-products` | An arbitrary dependent product, including an empty family or empty factors. The product of closed embeddings is closed; its double coordinate family is flattened using the disjoint union of index sets. |
| `product-realcompact` | Binary forward preservation; no converse is claimed without nonempty-factor hypotheses. |
| `countable-power-realcompact` | Forward preservation for the countable power. |
| `realcompact-implies-completely-regular` | Complete regularity is inherited from the evaluation product. |
| `realcompact-implies-hausdorff` | Hausdorffness is inherited from that product. |
| `compact-hausdorff-implies-realcompact` | Compactness and Hausdorffness both explicit. Continuous real functions separate points, and a continuous injection from a compact space into a Hausdorff space is a closed embedding. |
| `realcompact-pseudocompact-implies-compact` | No additional separation hypothesis: realcompactness already supplies it. Choose bounds for every continuous real function, use the compact product of the resulting intervals, and take its preimage under the closed evaluation embedding. |
| The real line's `realcompact` fact | A single real factor gives the required closed representation. This fact is not already derived by the implication rules. |

The source assumes completely regular Hausdorff spaces in its pseudocompactness theorem. The direct norm proof establishes the unbundled version used here. The compactness criterion includes Hausdorffness explicitly in the compact-to-realcompact direction, so it makes no assertion that every compact non-Hausdorff space is realcompact.

## Verification

Both standalone modules compile without warnings. The real generator ran against a scratch copy before integration, and its generated Lean file compiled. Clean build, lint, content checks, generator checks and strict site build passed. The first full Python run passed 657 tests and found two newly deducible witness-specific non-realcompactness facts absent from the expected lists. Both deductions were inspected: their premise is the witness’s failure of Hausdorffness. The lists were updated, the affected test passed, and the full rerun passed all 658 tests. All ten theorem proof/source links, the property citation and the real-line fact were checked.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
