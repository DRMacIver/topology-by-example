---
name: 'Weak infinite-dimensionality and finite powers'
order: 21
status: lean
lean: TopologyByExample.WeakProduct.Switch.mixed_weak_dimension_iff
---
## Statement

For separable $G$, the space $M(G,I,L)$ is
[weakly infinite-dimensional](../../../properties/weakly-infinite-dimensional.md)
if and only if every finite power of $G$ is weakly infinite-dimensional.

## Proof

*From finite powers of the group to the weak power.* Choose $a\ne b'$
in $G$. The sum $Z$ embeds as the closed subspace
$(G\times\{a\})\cup\{(a,b')\}$ of $G^2$, with $\star$ represented
by the isolated point $(a,b')$ of that subspace. Thus every finite
power of $Z$ embeds as a closed subspace of a finite power of $G$
and inherits weak infinite-dimensionality. Since $Z$ is second
countable and metrizable, apply the
[finite subproduct criterion](../../../theorems/weak-products-weak-dimension.md).

*From the weak power to finite powers of the group.* Any finite power
of $G$ occurs as a closed subspace by requiring finitely many chosen
coordinates to be active and fixing all other coordinates at the
centre. Partitions for closed pairs restrict to this subspace. $\blacksquare$
