---
name: "The countable compactness criterion for finite lower Vietoris hyperspaces"
kind: transfer
operator: finite-lower
rule: iff-all
property: countably-compact
status: lean
lean: TopologyByExample.FiniteLower.countablyCompact_iff
---
## Statement

The [finite lower Vietoris hyperspace](../operators/finite-lower.md)
of $X$ is [countably compact](../properties/countably-compact.md)
if and only if $X$ is.

## Proof

Taking hit sets or taking traces on the singletons turns
a countable open cover of one space into an open cover of the
other with [the same subcover indices](finite-lower-lindelof-degree.md).
A finite subcover on either side therefore gives one on the other. $\blacksquare$
