---
name: "The indiscrete double preserves and reflects $R_1$"
kind: transfer
operator: indiscrete-double
rule: iff-all
property: r1
status: lean
lean: TopologyByExample.IndiscreteHomeo.r1_prod_iff
lean_proof: "TopologyByExample.IndiscreteHomeo.r1_prod_iff (I := TopologyByExample.IndiscreteBool)"
---
## Statement

The [indiscrete double](../operators/indiscrete-double.md) of $X$ is
[$R_1$](../properties/r1.md) if and only if $X$ is.

## Proof

The first projection is onto and the open sets in the double are
precisely the inverse images of open sets in $X$. Thus two points are
distinguishable exactly when their projections are, and the same holds
for having disjoint neighbourhoods. $\blacksquare$
