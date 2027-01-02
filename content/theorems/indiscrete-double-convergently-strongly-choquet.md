---
name: Convergent play and the indiscrete double
kind: transfer
operator: indiscrete-double
rule: iff-all
property: convergently-strongly-choquet
status: lean
lean: TopologyByExample.ConvergentlyStronglyChoquetSpace.indiscreteDouble_iff
---
## Statement

The [indiscrete double](../operators/indiscrete-double.md) of $X$ is [convergently strongly Choquet](../properties/convergently-strongly-choquet.md) if and only if $X$ is.

## Proof

The added copies are topologically indistinguishable from their originals.
Collapsing indistinguishable points therefore gives homeomorphic quotient
spaces. Apply [invariance under the Kolmogorov quotient](kolmogorov-quotient-convergently-strongly-choquet.md)
in both directions. $\blacksquare$
