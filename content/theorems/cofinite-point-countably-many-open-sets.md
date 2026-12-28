---
name: Countable topologies and the cofinite-point extension
kind: transfer
operator: cofinite-point
rule: iff-all
property: countably-many-open-sets
status: lean
lean: TopologyByExample.CofinitePoint.countableOpens_iff
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md)
of $X$ has [countably many open sets](../properties/countably-many-open-sets.md)
if and only if $X$ does.

## Proof

The open sets missing the new point are precisely the open sets
of $X$. Those containing it correspond, by taking complements, to
finite closed subsets of $X$. There are only countably many closed
sets if the topology is countable. $\blacksquare$
