# Example 110: the zero-set presentation

## Checked source and scope

Steen and Seebach, second edition, Example 110, items 4–6, printed
pp. 131–132, gives the zero-set-ultrafilter construction. The earlier
[items 1–3 account](../batch-1/b1-source-audit.md)
uses the evaluation closure. This parcel completes the other presentation
and proves that the identifications preserve the specified inclusion of the
original space. It creates no second model of the ordinary-ultrafilter
compactification of the natural numbers.

The source takes a completely regular Hausdorff space, as in the definition
of Example 110. A zero-set ultrafilter means a maximal proper filter of the
zero-set lattice. Its requirement that the filter be an ordinary-ultrafilter
trace is proved, rather than imposed as an extra assumption. Arbitrary
ordinary-ultrafilter traces need not be maximal; that converse is not used.

## Source correspondence

| Source item | Formal content |
| --- | --- |
| 4: zero-sets and the closed basis on the original space | `IsZeroSet`, `ZeroSet`, `IsClosed.eq_iInter_zeroSets` |
| 4: maximal zero-set filters, point filters, ordinary-ultrafilter traces | `ZUltrafilter`, `mem_pure`, `exists_ultrafilter_trace` |
| 4: membership closed basis, dense embedding | `basic_inf`, `basic_sup`, `isTopologicalBasis_compl_basic`, `isDenseEmbedding_pure` |
| 5: compactness | `CompactSpace (ZUltrafilter X)` |
| 6: the common point of the image zero-set filter | `iInter_pullback_members` |
| 6: existence, uniqueness and continuity of extensions | `existsUnique_extension_described` |
| 6: agreement of the two compactifications | `evaluationHomeomorph`, `evaluationHomeomorph_pure` |

All unqualified names in the table are in `TopologyByExample.ZeroSets` or its
`ZUltrafilter` namespace. The construction actually gives a compact Hausdorff
space for every topological space; complete regularity and Hausdorffness are
needed for the original point map to be an embedding. Published statements
keep the original compactification hypotheses explicit.

The proof uses the source's lattice construction but a different compactness
argument: an ordinary ultrafilter on the filter space selects a proper
zero-set filter, which has a maximal extension to which the original
ultrafilter converges. This proves compactness directly. A maximal filter is
represented by an ordinary ultrafilter on the original space. Its image
limit in a compact Hausdorff target gives the extension value; the unique
common-point theorem verifies the exact source description of that value.

## Error in the last equality of item 6

The last equality on p. 132 identifies the inverse image of an arbitrary
target zero-set with its membership set. That equality is false. The already
reviewed `StoneCechConstruction.exists_zeroSet_inverseImage_failure` uses
`f(n)=1/(n+1)` into the unit interval and the target zero-set `{0}`. The
original inverse image is empty, while the ordinary-ultrafilter extension
is zero at a free ultrafilter. Both the empty source set and the target
singleton are explicitly proved to be zero-sets. This evidence is independent
of the zero-set construction developed here.

The corrected identity, proved in `preimage_closed_eq_iInter`, is

$$\bar f^{-1}(K)=\bigcap\{C_{f^{-1}(A)}:
A\text{ is a zero-set},\ K\subseteq\operatorname{int}A\}$$

for every closed target set $K$. If the extension value belongs to the
interior of a zero-set, its inverse image belongs to the original filter.
Conversely membership forces the value into that zero-set. Complete
regularity separates an exterior point from a closed set by a zero-set
neighborhood, giving the formula. Items 4–5 and the conclusion of item 6
therefore survive with this corrected continuity argument.

The coordinator owns the source-layer erratum and content/source difference
annotation. The imported source itself must remain unchanged. The reader
pages state the correct construction and formula directly.

## Remaining independent obligation

The CH theorem that every puncture of the canonical remainder is nonnormal
remains a separate proof obligation. Neither this construction, the completed
Parovičenko characterization, nor the butterfly theorem alone discharges it.
The checked van Mill proof and its additional requirements are in the ongoing
B2 notebook and T27 source audit.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
