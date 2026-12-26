---
name: 'Absorbing countable powers'
status: lean
lean: TopologyByExample.HomogeneousSigma.absorbs
order: 4
---
## Statement

For every countable set $B$,
$$
X^B\times S(X,I)\cong S(X,I).
$$
In particular $X\times S(X,I)\cong S(X,I)$.

## Proof

Choose a countably infinite subset $C$ of $A$ and a bijection
$B\sqcup C\to C$. Given a pair $(v,u)$, use this bijection to place
the entries of $v$ and $u|_C$ in the coordinates in $C$. Keep $u$
unchanged elsewhere. This preserves countable support. The inverse
reads the two sets of entries separately and also changes the
$\Sigma$-product tuple only on $C$. Each output coordinate in either
direction is a projection. Take $B$ a singleton for the last claim. $\blacksquare$
