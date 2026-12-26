---
name: 'Pseudocompactness and the countable power'
status: lean
lean: TopologyByExample.HomogeneousSigma.pseudo_iff
order: 18
when: [second-countable]
---
## Statement

Suppose $X$ is second countable. Then $S(X,I)$ is
[pseudocompact](../../../properties/pseudocompact.md)
if and only if $X^{\mathbb N}$ is pseudocompact.

## Proof

*From the countable power.* Every continuous real function on
$S(X,I)$ [factors](factorization.md) through a countable power
$X^E$. This power is a continuous image of $X^{\mathbb N}$
by restriction to a copy of $E$ in $\mathbb N$. Every continuous
real function on $X^E$ is therefore bounded.

*To the countable power.* Restriction to a countably infinite
set of coordinates maps $S(X,I)$ continuously onto $X^{\mathbb N}$
by [extension from those coordinates](sectors.md).
An unbounded continuous real function would pull back to one on
$S(X,I)$. $\blacksquare$
