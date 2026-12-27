---
name: 'Products of a Lindelöf P-group with a real-factorizable P-group'
kind: general
status: lean
lean: TopologyByExample.TaggedRows.Factor.p_product
concerns: {properties: [admits-topological-group-structure, p-space, lindelof]}
---
## Statement

Let $G$ be a Lindelöf P-group and $H$ an
[$\mathbb R$-factorizable](real-factorization-narrow.md) P-group.
Then $G\times H$ is $\mathbb R$-factorizable.

## Proof

Given a continuous $f:G\times H\to\mathbb R$, the
[$G_\delta$ diagonal criterion](p-space-constant-slices.md)
makes $y\mapsto f(-,y)$ locally constant on $H$. It therefore
has [countable range](real-factorizable-p-group-partition.md).

At a point of $G$, each of these countably many real functions
is constant on a neighbourhood, since $G$ is a P-space.
Intersect the neighbourhoods. This shows that the opposite
family $x\mapsto f(x,-)$ is locally constant on $G$. Now
[factor by slices](real-factorization-by-slices.md). $\blacksquare$
