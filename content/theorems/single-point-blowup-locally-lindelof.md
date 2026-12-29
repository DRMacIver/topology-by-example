---
name: The single-point indiscrete blow-up and local Lindelöfness
kind: transfer
operator: single-point-blowup
rule: iff-all
property: locally-lindelof
status: lean
lean: TopologyByExample.SinglePointBlowUp.locallyLindelofSpace_iff
---
## Statement

The [single-point indiscrete blow-up](../operators/single-point-blowup.md)
of $X$ is [locally Lindelöf](../properties/locally-lindelof.md) if and only if $X$ is.

## Proof

The open sets of the blow-up are precisely the inverse images of open
sets under the retraction onto $X$. Apply
[invariance of local Lindelöfness under inducing surjections](local-networks-inducing-surjections.md).
$\blacksquare$
