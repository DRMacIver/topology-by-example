---
name: Quasi-sobriety of products
kind: transfer
operator: product
rule: iff-all
property: quasi-sober
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.quasiSober_prod_iff
forward_lean: TopologyByExample.quasiSober_prod
---
## Statement

The product of two [quasi-sober](../properties/quasi-sober.md) spaces
is quasi-sober. If both factors are nonempty, the converse holds.

## Proof

Let $F$ be a nonempty irreducible closed set in the product. The closures of
its projections are irreducible closed sets. Choose a generic point of
each. Every open box about their pair meets $F$, since each of its two
coordinate conditions holds somewhere on $F$ and $F$ is irreducible.
Thus the pair belongs to $F$. It specialises to every point of $F$,
as this holds in each coordinate, so it is generic for $F$.

Conversely, each factor is a retract when both are nonempty. For an
arbitrary nonempty irreducible closed set in a retract, take a generic point of its closure
in the ambient space. Its image under the retraction belongs to the
original set by continuity and specialises to every point of it. $\blacksquare$
