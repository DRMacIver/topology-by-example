---
name: Convergent play and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: convergently-strongly-choquet
status: lean
lean: TopologyByExample.ConvergentlyStronglyChoquetSpace.quotient_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) is
[convergently strongly Choquet](../properties/convergently-strongly-choquet.md)
if and only if the original space is.

## Proof

The quotient map is a [continuous open surjection](convergent-choquet-open-images.md).
Conversely the topology upstairs is [induced by this map](convergent-choquet-subspaces.md),
whose range is the entire quotient. $\blacksquare$
