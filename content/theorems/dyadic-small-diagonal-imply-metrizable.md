---
name: Dyadic compacta with a small diagonal
kind: implication
hypotheses: [dyadic, small-diagonal]
conclusion: metrizable
status: lean
lean: TopologyByExample.SmallDiagonal.metrizable_of_dyadic
---
## Statement

Every [dyadic](../properties/dyadic.md) compactum with a
[small diagonal](../properties/small-diagonal.md) is
[metrizable](../properties/metrizable.md).

## Proof

A nonmetrizable dyadic compactum contains a copy of the
[Cantor cube of weight $\aleph_1$](../spaces/cantor-cube-omega-one/index.md)
by the [embedding argument for countably tight dyadic compacta](dyadic-countable-tightness-implies-metrizable.md).
A small diagonal [passes to subspaces](small-diagonal-injections.md).
But a product with a small diagonal can have
[only countably many nontrivial factors](small-diagonal-product-factors.md)
when it is nonempty, and this cube has $\aleph_1$. $\blacksquare$
