---
name: The single-point indiscrete blow-up and neighbourhoods with countable networks
kind: transfer
operator: single-point-blowup
rule: iff-all
property: locally-countable-network
status: lean
lean: TopologyByExample.SinglePointBlowUp.locallyCountableNetwork_iff
---
## Statement

The [single-point indiscrete blow-up](../operators/single-point-blowup.md)
of $X$ [locally has a countable network](../properties/locally-countable-network.md)
if and only if $X$ does.

## Proof

The retraction onto $X$ induces the topology of the blow-up.
Apply [invariance under inducing surjections](local-networks-inducing-surjections.md)
to this retraction. $\blacksquare$
