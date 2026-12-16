---
name: A pseudoradial weak Hausdorff space cannot contain $\beta\mathbb N$
kind: implication
hypotheses: [weak-hausdorff, contains-beta-nat]
conclusion: ~pseudoradial
status: lean
lean: TopologyByExample.not_pseudo_of_beta
---
## Statement

A [weak Hausdorff](../properties/weak-hausdorff.md) space containing a copy of
$\beta\mathbb N$ cannot be pseudoradial.

## Proof

The copy is closed because $\beta\mathbb N$ is compact Hausdorff.
If the ambient space were pseudoradial, then
[so would the copy be](closed-subspace-pseudoradial.md).
But $\beta\mathbb N$ is [extremally disconnected](../spaces/stone-cech-naturals/extremally-disconnected.md),
hence [sequentially discrete](extremally-disconnected-t2-implies-sequentially-discrete.md).
It would follow that all its
[countable sets were closed](pseudoradial-sequentially-discrete-implies-countable-sets-closed.md)
and thus that all its
[compact sets were finite](countable-sets-closed-implies-anticompact.md).
This contradicts the compactness of the infinite space $\beta\mathbb N$.
$\blacksquare$

## Notes

The [continuum power of the Sierpiński space](../spaces/sierpinski-continuum-power/index.md)
shows that the weak Hausdorff hypothesis cannot simply be dropped.
