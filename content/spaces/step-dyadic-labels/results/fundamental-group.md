---
name: The fundamental group of the step function quotient
status: lean
lean: TopologyByExample.StepDyadic.fundamentalGroup
order: 1
---
## Statement

The fundamental group at every point is isomorphic to the
[fundamental group of the dyadic double](../../dyadic-double/index.md) $W$.

## Proof

The [covering space](../aspherical.md) $E$ is contractible.
Left translations by constants act freely and transitively on
each fibre. Thus the endpoint of a loop lifted from a fixed
representative determines its homotopy class, and every translate
occurs. Concatenation corresponds to multiplication of the
translations, with inversion identifying the opposite group
with $W$ if the reverse order of composition is used. $\blacksquare$
