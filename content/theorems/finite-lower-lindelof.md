---
name: "The Lindelöf property for finite lower Vietoris hyperspaces"
kind: transfer
operator: finite-lower
rule: iff-all
property: lindelof
status: lean
lean: TopologyByExample.FiniteLower.lindelof_iff
---
## Statement

The [finite lower Vietoris hyperspace](../operators/finite-lower.md)
of $X$ is [Lindelöf](../properties/lindelof.md)
if and only if $X$ is.

## Proof

Taking hit sets or taking traces on the singletons turns
an arbitrary open cover of one space into an open cover of the
other with [the same subcover indices](finite-lower-lindelof-degree.md).
A countable subcover on either side therefore gives one on the other. $\blacksquare$
