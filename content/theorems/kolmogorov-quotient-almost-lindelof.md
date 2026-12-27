---
name: Almost Lindelöfness and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: almost-lindelof
status: lean
lean: TopologyByExample.KolmogorovQuotient.almostLindelof_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$ is
[almost Lindelöf](../properties/almost-lindelof.md) if and only if $X$ is almost Lindelöf.

## Proof

*From the space to its quotient.* The quotient map is onto, and every open set
is a union of fibres of this map. Thus the topology of $X$ is induced by the map.
Apply [invariance under inducing surjections](almost-lindelof-inducing-surjections.md).

*From the quotient to the space.* Apply the reverse direction of
[the same equivalence](almost-lindelof-inducing-surjections.md). $\blacksquare$
