---
name: Lindelöf $G_\delta$ modifications and the single-point indiscrete blow-up
kind: transfer
operator: single-point-blowup
rule: iff-all
property: lindelof-gdelta-modification
status: lean
lean: TopologyByExample.LindelofGDeltaModification.singlePoint_iff
---
## Statement

A space $X$ has a [Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md)
if and only if its [single-point indiscrete blow-up](../operators/single-point-blowup.md) does.

## Proof

The retraction onto $X$ is surjective and induces the topology
of the blow-up.
Apply the [inducing surjection theorem](lindelof-gdelta-modification-induced.md). $\blacksquare$
