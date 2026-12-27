---
name: 'Selective sequential pseudocompactness of the Kolmogorov quotient'
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: selectively-sequentially-pseudocompact
status: lean
lean: TopologyByExample.SelectivelySequentiallyPseudocompactSpace.quotient_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$ is
[selectively sequentially pseudocompact](../properties/selectively-sequentially-pseudocompact.md) if and only if $X$ is.

## Proof

Every open set in $X$ is a union of indistinguishability classes. Its
image under the quotient map is therefore open with the original set as
preimage. Hence the result follows in both directions by
[invariance under inducing surjections](selectively-sequentially-pseudocompact-inducing-surjections.md). $\blacksquare$
