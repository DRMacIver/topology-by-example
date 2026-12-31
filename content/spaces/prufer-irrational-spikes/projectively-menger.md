---
value: false
status: lean
lean: TopologyByExample.PruferIrrationalSpikes.not_projectivelyMenger
---
Let $h$ be the horizontal coordinate on the upper half-plane, extended
by $h([a,u])=a$. It is continuous on $P$, since in the chart at $a$
it has the form $(u,y)\mapsto a+uy$. Consider the continuous map
$$
(p,t)\longmapsto (t,t h(p))
$$
to the ordinary plane. Its image is separable and metrizable, and
its intersection with $\{1\}\times\mathbb R$ is exactly
$\{1\}\times(\mathbb R\setminus\mathbb Q)$.

This closed subspace of the image is [homeomorphic to Baire space](../baire-space/results/irrationals.md)
$\mathbb N^{\mathbb N}$. It cannot be [Menger](../../properties/menger.md), since a
[Menger countable power has compact factor](../../theorems/countable-power-menger-implies-compact.md)
and the discrete naturals are not compact. The Menger property
passes to closed subspaces by enlarging each open cover member to
include the complement of the subspace. Hence the image itself
fails to be Menger. $\blacksquare$
