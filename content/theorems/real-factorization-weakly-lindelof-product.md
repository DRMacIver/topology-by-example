---
name: 'Products of a Lindelöf P-group with a weakly Lindelöf factor'
kind: general
status: lean
lean: TopologyByExample.TaggedRows.Factor.weak_product
concerns: {properties: [admits-topological-group-structure, p-space, lindelof, weakly-lindelof]}
---
## Statement

Let $G$ be a Lindelöf P-group and $H$ a weakly Lindelöf
[$\mathbb R$-factorizable group](real-factorization-narrow.md).
Then $G\times H$ is $\mathbb R$-factorizable.

## Proof

For any continuous $f:G\times H\to\mathbb R$, interchange the
factors and apply the
[weakly Lindelöf slice theorem](p-space-weakly-lindelof-slices.md).
The map $x\mapsto f(x,-)$ is locally constant on $G$, so the
[factorisation by slices](real-factorization-by-slices.md) applies. $\blacksquare$
