---
name: 'Two compactness tests'
status: lean
lean: TopologyByExample.HomogeneousSigma.compactness
order: 9
---
## Statement

The space $S(X,I)$ is [$\omega$-bounded](../../../properties/omega-bounded.md)
if and only if $X$ is $\omega$-bounded. It is
[sequentially compact](../../../properties/sequentially-compact.md)
if and only if $X$ is sequentially compact.

## Proof

*From the factor.* A countable subset $D$ of $S(X,I)$ lies in
the [closed sector](sectors.md) on the countable union $C$ of its
supports. If $X$ is $\omega$-bounded then $\overline D$ lies in
the copy of
$$
\prod_{j\in C}\overline{\pi_j(D)}
$$
in that sector. This product is compact and $\overline D$ is
closed in it. If $X$ is sequentially compact, any sequence in $D$
has a convergent subsequence in the sector, since a countable product
of sequentially compact spaces is sequentially compact by successive
subsequence extraction and diagonalization.

*To the factor.* Lift a countable set along a
[coordinate line](lines.md). Under $\omega$-boundedness its lift
has compact closure. Projection of this closure contains the original
closure, because the line maps every point of the original closure
into the closure of the lift. Thus the original closure is a closed
subset of a compact set. For sequential compactness lift a sequence
and project a convergent subsequence. $\blacksquare$
