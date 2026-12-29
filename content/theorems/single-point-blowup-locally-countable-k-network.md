---
name: The single-point indiscrete blow-up and neighbourhoods with countable $k$-networks
kind: transfer
operator: single-point-blowup
rule: iff-all
property: locally-countable-k-network
status: lean
lean: TopologyByExample.SinglePointBlowUp.locallyCountableKNetwork_iff
---
## Statement

The [single-point indiscrete blow-up](../operators/single-point-blowup.md)
of $X$ [locally has a countable $k$-network](../properties/locally-countable-k-network.md)
if and only if $X$ does.

## Proof

Use the retraction onto $X$, which is surjective and induces the topology
of the blow-up. The neighbourhood condition for countable $k$-networks
[is invariant under inducing surjections](local-networks-inducing-surjections.md).
$\blacksquare$
