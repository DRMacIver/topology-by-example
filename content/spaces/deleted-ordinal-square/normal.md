---
value: false
status: lean
lean: TopologyByExample.DeletedOrdinalSquare.not_normalSpace
---
## Proof

The diagonal and the top edge are disjoint closed subsets of $\Omega$.
If $\Omega$ were normal, Urysohn's lemma would give a continuous real-valued
function equal to zero on the diagonal and one on the top edge. But every
continuous real-valued function is
[constant on a sufficiently late deleted corner neighbourhood](results/tail-constancy.md).
Such a neighbourhood meets both sets, a contradiction. $\blacksquare$
