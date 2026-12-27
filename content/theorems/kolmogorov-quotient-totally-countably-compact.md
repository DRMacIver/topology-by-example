---
name: 'Total countable compactness of the Kolmogorov quotient'
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: totally-countably-compact
status: lean
lean: TopologyByExample.TotallyCountablyCompactSpace.quotient_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$ is
[totally countably compact](../properties/totally-countably-compact.md) if and only if $X$ is.

## Proof

Every open set in $X$ is a union of indistinguishability classes. Its
image under the quotient map is therefore open with the original set as
preimage. Hence the result follows in both directions by
[invariance under inducing surjections](totally-countably-compact-inducing-surjections.md). $\blacksquare$
