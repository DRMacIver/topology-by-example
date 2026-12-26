---
name: Quasi-H-closedness and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: quasi-h-closed
status: lean
lean: TopologyByExample.KolmogorovQuotient.quasiHClosed_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$ is
[quasi-H-closed](../properties/quasi-h-closed.md) if and only if $X$ is quasi-H-closed.

## Proof

*From the space to its quotient.* The quotient map is onto, and every open set
is a union of fibres of this map. Thus the topology of $X$ is induced by the map.
Apply [invariance under inducing surjections](quasi-h-closed-inducing-surjections.md).

*From the quotient to the space.* Apply the reverse direction of
[the same equivalence](quasi-h-closed-inducing-surjections.md). $\blacksquare$
