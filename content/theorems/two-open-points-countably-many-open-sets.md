---
name: Countable topologies after adjoining two isolated points
kind: transfer
operator: two-open-points
rule: iff-all
property: countably-many-open-sets
status: lean
lean: TopologyByExample.TwoOpenPoints.countableOpens_iff
---
## Statement

The [extension by two isolated points](../operators/two-open-points.md)
of $X$ has [countably many open sets](../properties/countably-many-open-sets.md)
if and only if $X$ does.

## Proof

Taking open traces on $X$ recovers every open set of $X$, since
one can adjoin both isolated points to it. For each trace there are
at most four choices of which isolated points to include. $\blacksquare$
