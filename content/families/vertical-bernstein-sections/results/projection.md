---
name: 'Projection onto the base'
order: 2
status: lean
lean: TopologyByExample.VerticalBernstein.open_project
---
## Statement

The projection $\pi:Y_S\to S$ is an open continuous surjection.

## Proof

Continuity follows by restriction and surjectivity by
[density of every fibre](fibres.md). For a product $U\times W$ of
nonempty open sets,
$$
  \pi[Y_S\cap(U\times W)]=S\cap U
$$
because each fibre meets $W$. Such patches form a base. $\blacksquare$
