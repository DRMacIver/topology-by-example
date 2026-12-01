# Generic constructions and collections in the book

Status: audit in progress, 1 December 2026. This supplements the source-space
inventory; it does not remove any unresolved concrete example from that inventory.
All 61 cells in each of these eleven rows of the imported general chart are blank.
A generic construction has no single fixed property assignment. A collection may
contain several concrete spaces and must be checked item by item.

| Example | Kind | Current evidence and remaining work |
| --- | --- | --- |
| 5, partition topology | Family | The arbitrary-partition topology is identified with the disjoint sum of its indiscrete fibres; its open sets are exactly saturated unions. Odd-even and deleted-integer presentations are identified explicitly, and the doubled discrete real line is integrated with its full chart row. |
| 12, closed extension | Operator | The definition in item 20, p. 46 matches `content/operators/closed-extension.md` and `ClosedExtension.isOpen_iff` in Lean. Existing constructed rows and transfer theorems provide its uses. No single unconditional row is appropriate. |
| 16, open extension | Operator | The definition in item 8, p. 48 matches `content/operators/open-extension.md` and `OpenExtension.isOpen_iff` in Lean. Existing constructed rows and transfer theorems provide its uses. No single unconditional row is appropriate. |
| 32, special subsets of the real line | Collection | All ten items, including the fourteen closure–complement subsets, have exact space identifications and their additional ambient/metric illustrations. Existing representatives are retained where homeomorphisms identify them; every new row has its complete main-property profile. See the [itemised audit](book-32-coverage.md). |
| 33, special subsets of the plane | Collection | Both members are integrated: the closed hyperbolic region (item 1), with its nonclosed projection, and the plane minus the rational-coordinate pairs (item 2). Each has a complete book-property row and independently checked proofs. |
| 34, one-point compactification | Operator | The open-set definition on p. 63 matches `content/operators/one-point-compactification.md` and Mathlib's `OnePoint`. Existing constructed rows and transfer theorems provide its uses, including the named non-Hausdorff example on the rationals. |
| 39, order topology | Family/construction | The open-ray definition, convex components, normality, compactness/completeness, connected-order criterion in both directions, and cut-point illustration are accounted for using the existing theory plus the finite supplement. Empty-carrier conventions and representative coverage are explicit in the [source account](book-39-134-coverage.md). |
| 110, Stone–Čech compactification | Operator | The general evaluation-cube closure, dense embedding, compact Hausdorff extension property and unique comparison preserving the original space are integrated in `StoneCechConstruction` and `StoneCechUniversal`. This accounts for the primary construction and items 1–3. Items 4–6 now have the exact zero-set-ultrafilter presentation, closed basis, dense embedding, extension and inclusion-preserving identification. The false final equality in item 6 has a formal counterexample and a corrected continuity formula; see the [source audit](../unified-execution/batch-4/zero-set-source-audit.md). |
| 134, bounded metrics | Topology-preserving construction | All eight items are accounted for: both metric transformations and exact topologies, total-boundedness obstruction, arbitrary iteration, open/closed-ball comparison, weighted product metric, and the incomplete compressed real metric with its explicit Cauchy sequence and distance bound. The [itemised account](book-39-134-coverage.md) keeps metric statements separate from topological rows. |
| 137, Cauchy completion | Operator | The exact quotient of Cauchy sequences by distance tending to zero is now isometrically identified with the completion. Its metric is the limit of representative distances; constant sequences give a dense isometry and the quotient is complete. Property signs beyond universal consequences depend on the input. |
| 138, Hausdorff metric | Hyperspace construction | The exact nonempty bounded closed-set carrier now has its Hausdorff metric, with finiteness and the full maximum-of-suprema-of-infima formula proved. No compactness restriction is imposed; an empty ambient space gives an empty hyperspace. The source contains no further concrete example here. |

The three existing extension/compactification definitions above were compared
with the second edition directly. Their correspondence concerns the construction,
not a claim that every property has a fixed value independent of the input.
The remaining generic entries stay visible until the listed work is done.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
