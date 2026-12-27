---
name: Lindelöf $G_\delta$ modifications and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: lindelof-gdelta-modification
status: lean
lean: TopologyByExample.LindelofGDeltaModification.quotient_iff
---
## Statement

A space $X$ has a [Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) does.

## Proof

The quotient map is onto and induces the topology of $X$
since each open set is a union of indistinguishability classes.
Apply the [inducing surjection theorem](lindelof-gdelta-modification-induced.md). $\blacksquare$
