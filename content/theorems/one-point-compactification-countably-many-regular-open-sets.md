---
name: "Regular open sets at infinity"
kind: transfer
operator: one-point-compactification
rule: iff-all
property: countably-many-regular-open-sets
status: lean
lean: TopologyByExample.Cardinals.onePoint_countablyManyRegularOpenSets
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md)
$X^*$ has [countably many regular open sets](../properties/countably-many-regular-open-sets.md)
if and only if $X$ does.

## Proof

The trace of a regular open set on an open subspace is regular open,
since interior and closure commute with restriction to an open subspace.
At most two subsets of $X^*$ have a given trace on $X$. Conversely,
each regular open set $U$ of $X$ is the trace of the interior in $X^*$
of its closure in $X^*$. $\blacksquare$
