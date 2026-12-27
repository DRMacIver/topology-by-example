---
name: 'Fixed points of homeomorphisms'
order: 12
status: lean
lean: TopologyByExample.WeakProduct.Switch.fixed_point_iff
---
## Statement

Every homeomorphism of $M(G,I,L)$ has a fixed point if and only
if $L$ is finite.

## Proof

*The common fixed point for finite $L$.* The tuple with every entry
$\star$ belongs to the space. It is the only singleton
[connected component](components.md), since at any active coordinate
we can vary the entry throughout $G$ within its component. Every
homeomorphism therefore fixes this tuple.

*A fixed-point-free homeomorphism for infinite $L$.* Split off the
coordinates in $L$. The space is a product of the two weak subproducts,
since a support is finite exactly when both parts are finite. The first
factor is $M(G,L,L)$, which [admits a compatible group structure](group.md).
A nonidentity translation on it times the identity on the other factor
has no fixed point. $\blacksquare$
