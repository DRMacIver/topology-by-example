---
name: Compact point closures and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: compact-point-closures
status: lean
lean: TopologyByExample.CompactPointClosures.quotient_iff
---
## Statement

A space has [compact point closures](../properties/compact-point-closures.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) does.

## Proof

The quotient map $q:X\to Q$ is closed and continuous, so
$q(\overline{\{x\}})=\overline{\{q(x)\}}$. Moreover, every open set of
$X$ is the preimage of an open set of $Q$. A subset of $X$ is therefore
compact exactly when its image is compact. Apply this to the point
closures and use surjectivity. $\blacksquare$
