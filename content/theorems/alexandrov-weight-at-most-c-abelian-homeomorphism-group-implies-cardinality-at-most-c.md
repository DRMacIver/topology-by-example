---
name: A weight bound for Alexandrov spaces with abelian homeomorphism groups
kind: implication
hypotheses: [alexandrov, weight-at-most-c, abelian-homeomorphism-group]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.NetworkMultiplicity.alexandrov_weight_abelian
---
## Statement

An [Alexandrov space](../properties/alexandrov.md) of
[weight at most $\mathfrak c$](../properties/weight-at-most-c.md) with an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

On three distinct topologically indistinguishable points $x,y,z$, the
transpositions $(x\,y)$ and $(y\,z)$ would preserve every open set,
giving two homeomorphisms that do not commute. Hence each class has at
most two points. A basis is a network, so the
[network bound](alexandrov-network-countable-classes.md) applies with
$\kappa = \mathfrak c$. $\blacksquare$
