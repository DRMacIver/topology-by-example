---
name: The $\alpha_1$ property for a test of the eventual value
kind: general
concerns:
  properties: [admits-topological-group-structure, alpha-1, first-countable]
status: lean
lean: TopologyByExample.FrechetJoin.tested_alpha
---
## Statement

Let $h:L\to G$ be a homomorphism of abelian groups, with $G$ carrying
a topology in which the neighbourhoods of each point have countably
based traces on each countable subset. Give the
[group of eventually constant sequences](eventual-sequence-coarse.md)
$E(L)$ the topology induced by $(\ell,s)\mapsto(h(\ell),s)$ into
$G\times L_d^{\mathbb N}$. Then $E(L)$ is an [$\alpha_1$-space](../properties/alpha-1.md).

## Proof

The discrete power is first countable and therefore has countably
based traces. So does the [product](neighbourhood-traces-product.md),
which is consequently [$\alpha_1$](alpha-one-neighbourhood-traces.md).
The amalgamating set lies in the union of the given converging sets,
so the property passes to the embedded subspace. $\blacksquare$
