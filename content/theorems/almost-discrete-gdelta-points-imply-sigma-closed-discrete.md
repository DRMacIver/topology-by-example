---
name: 'Closed discrete covers of almost discrete spaces with $G_\delta$ points'
kind: implication
hypotheses: [almost-discrete, gdelta-points]
conclusion: sigma-closed-discrete
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.sigmaClosedDiscrete
---
## Statement

An [almost discrete](../properties/almost-discrete.md) space with
[$G_\delta$ points](../properties/gdelta-points.md) is
[σ-closed-discrete](../properties/sigma-closed-discrete.md).

## Proof

Write the singleton of the unique nonisolated point $p$ as
$\{p\}=\bigcap_n U_n$ with each $U_n$ open. Then $X\setminus U_n$
is a closed set of isolated points. These sets cover all points
other than $p$, and $\{p\}$ is itself closed because its complement
is a union of open singletons. $\blacksquare$
