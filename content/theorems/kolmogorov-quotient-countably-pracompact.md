---
name: 'Countable pracompactness of the Kolmogorov quotient'
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: countably-pracompact
status: lean
lean: TopologyByExample.CountablyPracompactSpace.quotient_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$ is
[countably pracompact](../properties/countably-pracompact.md) if and only if $X$ is.

## Proof

Every open set in $X$ is a union of indistinguishability classes. Its
image under the quotient map is therefore open with the original set as
preimage. Hence the result follows in both directions by
[invariance under inducing surjections](countably-pracompact-inducing-surjections.md). $\blacksquare$
