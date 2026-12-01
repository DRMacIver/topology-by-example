# P-space permanence and Lindelöf results: verification

This parcel closes the remaining statements listed in T01 and T03. T02 was checked at the preceding checkpoint. All work is in the task worktree; no deployment is claimed.

## Source and statement audit

Misra's Proposition 2.2 gives subspaces, disjoint sums, finite products and T1 quotients. The paragraph immediately following it distinguishes ordinary products from P-products and supplies the infinite-product obstruction. Proposition 4.1 and its following discussion give the local-compactness collapse. Proposition 4.2(a), (b), (h) gives the three Lindelöf results in the shortlist. The source's standing T1 assumption is retained wherever the argument uses it; several permanence proofs establish the result without separation assumptions.

The thirteen new pages were checked in a separate pass after their prose was written:

| Page | Statement checked against declaration | Proof audit |
|---|---|---|
| `discrete-implies-p-space` | `DiscreteTopology.pSpace` | Every set is open; no separation or nonemptiness hypothesis. |
| `p-space-neighbourhood-intersections` | `pSpace_iff_countableInterFilter_nhds` | Both directions, at each point; a neighbourhood need not itself be open. |
| `product-p-space` | `PSpace.prod` | Countably many boxes, then intersections in each of the two factors. |
| `p-space-finite-products` | `PSpace.pi` | Finite dependent products, including the empty product. |
| `sum-p-space` | `PSpace.sum` | Openness checked on the two summands. |
| `p-space-disjoint-unions` | `PSpace.sigma` | Arbitrary index type, no countability restriction on the family. |
| `p-space-infinite-product-obstruction` | `not_pSpace_pi_infinite` | All factors are T1 and nontrivial; the sequence changes distinct coordinates, converges coordinatewise, and never equals its limit. |
| `p-space-weakly-locally-compact-discrete` | `PSpace.discreteTopology_of_weaklyLocallyCompactSpace` | Compact neighbourhoods are finite by the previously proved T1 countably compact collapse. Removing the other points leaves an open singleton. |
| `p-space-lindelof-subsets-closed` | `PSpace.isClosed_of_isLindelof` | Ambient Hausdorffness is explicit; the subset need not itself be open. The cover proof and the formal cluster-filter proof give the same closedness statement. |
| `p-space-lindelof-regular` | `PSpace.regularSpace_of_lindelofSpace` | Hausdorff separation plus the Lindelöf closed complement produces a closed neighbourhood inside each open neighbourhood. |
| `p-space-lindelof-normal` | `PSpace.normalSpace_of_lindelofSpace` | Regularity followed by regular Lindelöf normality. The two countable families of shrunken neighbourhoods in the exposition are disjoint by comparing their indices. |
| `p-space-lindelof-product` | `PSpace.lindelofSpace_prod` | Only the first factor needs to be a P-space; both must be Lindelöf. The countable tube argument corresponds to the formal refinement of a countably intersection-closed filter. Empty factors are allowed. |
| `p-space-lindelof-finite-products` | `PSpace.lindelofSpace_pi` | Finite dependent products. The proof handles the empty index and transports the induction step through the product decomposition. |

No page asserts anything about infinite P-products. The product transfer records only the first-factor P-space hypothesis proved by its declaration. The finite-product theorem states the symmetric finite-family result separately. The generated check tests the exact implication and transfer clauses, and checks all general declarations for standard axioms. The general theorem statements also received the manual type/prose comparison above.

## Verification record

The standalone module compiled without warnings. Before moving the staged pages into `content/`, the real generator ran against a scratch copy of the full content tree containing the thirteen pages; its generated Lean file compiled successfully. The clean build and lint passed, all 658 Python tests passed, content validation and both generator checks passed, and the strict site build produced 1,504 pages. Proof links were inspected on all thirteen new theorem pages, and source links on all eleven cited pages.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
