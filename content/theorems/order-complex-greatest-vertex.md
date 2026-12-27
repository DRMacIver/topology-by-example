---
name: Greatest supported vertices and monotone maps
kind: general
concerns: {properties: [cw-complex, compact]}
status: lean
lean: TopologyByExample.McCord.Realization.greatestVertex_map
---
## Statement

For $w$ in the realisation of the order complex of a finite
partially ordered set, let $v(w)$ be the greatest vertex with
positive weight in $w$. For every monotone map $f:P\to Q$ of
finite partially ordered sets and every $w\in|P|$,
$$
v(|f|(w))=f(v(w)).
$$

## Proof

[Summing weights in each fibre](order-complex-composition.md)
takes the positive support to its image. The support is a
nonempty finite chain. Its greatest element maps to a member
of the image above every other member. $\blacksquare$
