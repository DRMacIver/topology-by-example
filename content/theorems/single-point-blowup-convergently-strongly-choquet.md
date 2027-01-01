---
name: Convergent play and the single-point indiscrete blow-up
kind: transfer
operator: single-point-blowup
rule: iff-all
property: convergently-strongly-choquet
status: lean
lean: TopologyByExample.ConvergentlyStronglyChoquetSpace.singlePointBlowUp_iff
---
## Statement

The [single-point indiscrete blow-up](../operators/single-point-blowup.md) of $X$ is [convergently strongly Choquet](../properties/convergently-strongly-choquet.md) if and only if $X$ is.

## Proof

The added copies are topologically indistinguishable from their originals.
Collapsing indistinguishable points therefore gives homeomorphic quotient
spaces. Apply [invariance under the Kolmogorov quotient](kolmogorov-quotient-convergently-strongly-choquet.md)
in both directions. $\blacksquare$
