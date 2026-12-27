---
name: 'Weak contractibility of the product'
status: lean
lean: TopologyByExample.HomogeneousSigma.weak_iff
order: 11
---
## Statement

The space $S(X,I)$ is
[weakly contractible](../../../properties/weakly-contractible.md)
if and only if $X$ is weakly contractible.

## Proof

*From the factor.* A map of a sphere into $S(X,I)$ has
[separable image](separable-images.md), so it lands in a
[countable sector](sectors.md). In this power of $X$, combine
nullhomotopies of its coordinate maps. The resulting homotopy is
continuous in the product topology and ends at a constant tuple.
Include it back into $S(X,I)$.

*To the factor.* Compose a sphere map into $X$ with a
[coordinate line](lines.md), contract the composite in $S(X,I)$
and project the nullhomotopy onto that coordinate. $\blacksquare$
