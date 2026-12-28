---
name: 'How countable paracompactness restricts the labels'
order: 21
when: [rich]
status: lean
lean: TopologyByExample.FibrePatches.Carrier.regular_of_paracompact
---
## Statement

If $K$ is countably paracompact, then $Y$ is regular.

## Proof

Fix $y$ and an open neighbourhood $W$ of $y$. Put
$E_n=\overline{U_n(y)}\setminus W$. These closed sets decrease to
the empty set, since every other point has a neighbourhood disjoint
from some $U_n(y)$. If $E_n$ is empty for any $n$, we have the
required closed neighbourhood inside $W$.

Suppose instead that $b_n\in E_n$ for every $n$. In $K$ expand
$q^{-1}(E_n)\cap K$ to
[decreasing open sets](../../../theorems/countably-paracompact-decreasing-closed-sets.md)
$G_n$ whose closures have empty intersection. By the
[expansion lemma](expansions.md) all but countably many full fibres
meet $G_n$ in labels in $U_n(y)$, since $b_n\in\overline{U_n(y)}$.
Remove the exceptions for all $n$ at once. Uncountably many codes
remain, so [selection near $y$](selection.md) gives points
$x_n\in G_n$ converging in $X$. Their limit lies in $K$ and in
every $\overline{G_n}$, a contradiction. $\blacksquare$
