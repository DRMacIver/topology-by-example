---
name: Quasi-regularity and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: quasi-regular
status: lean
lean: TopologyByExample.KolmogorovQuotient.quasiRegular_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$ is
[quasi-regular](../properties/quasi-regular.md) if and only if $X$ is quasi-regular.

## Proof

*From the space to its quotient.* The quotient map is onto, and every open set
is a union of fibres of this map. Thus the topology of $X$ is induced by the map.
Apply [invariance under inducing surjections](quasi-regular-inducing-surjections.md).

*From the quotient to the space.* Apply the reverse direction of
[the same equivalence](quasi-regular-inducing-surjections.md). $\blacksquare$
