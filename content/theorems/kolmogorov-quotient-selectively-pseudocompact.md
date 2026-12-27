---
name: 'Selective pseudocompactness of the Kolmogorov quotient'
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: selectively-pseudocompact
status: lean
lean: TopologyByExample.SelectivelyPseudocompactSpace.quotient_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$ is
[selectively pseudocompact](../properties/selectively-pseudocompact.md) if and only if $X$ is.

## Proof

Every open set in $X$ is a union of indistinguishability classes. Its
image under the quotient map is therefore open with the original set as
preimage. Hence the result follows in both directions by
[invariance under inducing surjections](selectively-pseudocompact-inducing-surjections.md). $\blacksquare$
