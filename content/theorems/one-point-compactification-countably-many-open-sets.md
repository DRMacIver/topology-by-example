---
name: "Countable topologies at infinity"
kind: transfer
operator: one-point-compactification
rule: iff-all
property: countably-many-open-sets
status: lean
lean: TopologyByExample.Cardinals.onePoint_countablyManyOpenSets
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md)
$X^*$ has [countably many open sets](../properties/countably-many-open-sets.md)
if and only if $X$ does.

## Proof

Every open subset of $X$ is open in $X^*$. Conversely an open subset
of $X^*$ is determined by its open trace on $X$ and the choice of
whether to include the added point. $\blacksquare$
