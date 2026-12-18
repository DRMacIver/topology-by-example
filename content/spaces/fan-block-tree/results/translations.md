---
name: Every homeomorphism is a left translation
order: 1
status: lean
lean: TopologyByExample.FanTree.translations
---
## Statement

Every homeomorphism of the [tree with convergent fans](../index.md)
is a left translation.

## Proof

Use the [first-letter coordinates](../../../theorems/hyperconnected-block-tree.md)
$D_j$ of the original tree. The steps from $g$ to $gp_i$ and from
$gp_i$ to $gq_i$ lie in the stars centred at $gp_i$ and $gq_i$,
respectively. Since $D_j$ is constant on every star except its own,
$$
D_j(gq_i)=D_j(gp_i)=D_j(g)
$$
unless $j=gp_i$ or $j=gq_i$. This excludes at most two indices $i$.
Consequently the preimage under $D_j$ of every block open set
satisfies the extra condition on rows, and $D_j$ is still continuous.

Each star parametrisation $s_g$ also remains continuous because
every open set still has open trace on the star. For any homeomorphism
$h$ the maps $D_j h s_g$ are therefore
[constant or the identity](../../few-maps-limits/results/blocks.md).
The [coordinate argument for the original tree](../../../theorems/block-tree-translations.md)
now applies. The coordinates separate points, and for $j\ne k$ each
vertex $z$ satisfies either $D_j(z)=D_j(k)$ or $D_k(z)=D_k(j)$.
It follows that exactly one $D_j h s_g$ is the identity and all
others have the values they take at $j$. Thus $h s_g=s_j$,
giving $h(ga_i)=h(g)a_i$ for each generator, and $h(g)=h(1)g$.
$\blacksquare$
