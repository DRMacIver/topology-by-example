---
name: Feeble compactness and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: feebly-compact
status: lean
lean: TopologyByExample.KolmogorovQuotient.feeblyCompact_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$ is
[feebly compact](../properties/feebly-compact.md) if and only if $X$ is feebly compact.

## Proof

*From the space to its quotient.* The quotient map is onto, and every open set
is a union of fibres of this map. Thus the topology of $X$ is induced by the map.
Apply [invariance under inducing surjections](feebly-compact-inducing-surjections.md).

*From the quotient to the space.* Apply the reverse direction of
[the same equivalence](feebly-compact-inducing-surjections.md). $\blacksquare$
