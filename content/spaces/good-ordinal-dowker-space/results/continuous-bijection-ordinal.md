---
name: A continuous bijection to a W-group subspace
status: lean
lean: TopologyByExample.ChartOrdinal.wgroup_contrast
order: 40
---
## Statement

The space has a continuous bijection to the
[ordinary space of countable ordinals](../../omega-one/index.md).
The codomain
[embeds in a topological $W$-group](../../../properties/embeds-in-w-group.md),
whereas the domain does not.

## Proof

The identity on ordinals is continuous because each initial
segment $[0,\alpha]$ is clopen in the domain. These segments and
their complements generate the usual order topology. The ordinary
space of countable ordinals [embeds in a $W$-group](../../omega-one/embeds-in-w-group.md). The finer
topology [prevents such an embedding](../embeds-in-w-group.md)
by the obstruction for locally countable σ-discrete spaces. $\blacksquare$
