---
value: false
status: lean
lean: TopologyByExample.SierpinskiPower.not_alphaFour
---
## Justification

Index the coordinates by the functions $d:\mathbb N\to\mathbb N$, which
also form a set of cardinality continuum. Write
$$
A_{n,k}=\{d:d(n)\ne k\}.
$$
These points are all distinct, since the value at one coordinate of a
function can be prescribed independently of its value at another. For each
$n$ the sequence $(A_{n,k})_k$ converges to the whole index set. Indeed, each
basic neighbourhood requires only finitely many functions to be present.

If a set meets infinitely many of these sequences, choose one point from
each sequence it meets. Write the chosen points as $A_{n,d(n)}$, extending
$d$ arbitrarily to the remaining indices. The neighbourhood requiring
$d$ to be present misses every chosen point, so the set does not converge
to the whole index set. $\blacksquare$
