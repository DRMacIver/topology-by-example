---
name: The Kolmogorov quotient preserves and reflects σ-connectedness
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: sigma-connected
status: lean
lean: TopologyByExample.KolmogorovQuotient.sigmaConnected_iff
---
## Statement

A space is [σ-connected](../properties/sigma-connected.md) if and only if
its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) is.

## Proof

Every closed set is a union of classes of topologically indistinguishable
points, since its complement is open. The quotient map therefore sends
a partition into nonempty closed sets to a partition into nonempty closed
sets with the same number of parts. Taking inverse images reverses this
operation. In particular, the space has a nontrivial countable closed
partition exactly when the quotient does. $\blacksquare$
