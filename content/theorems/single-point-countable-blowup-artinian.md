---
name: Artinian spaces and the countable single-point indiscrete blow-up
kind: transfer
operator: single-point-countable-blowup
rule: iff-all
property: artinian
status: lean
lean: TopologyByExample.ArtinianSpace.singlePointBlowUpBy_iff
---
## Statement

The [countable single-point indiscrete blow-up](../operators/single-point-countable-blowup.md)
$\operatorname{BlowUp}_1^{\aleph_0}(X)$ is [Artinian](../properties/artinian.md) if and only if $X$ is.

## Proof

The retraction onto $X$ is surjective and induces the topology of the
blow-up. This also holds for $X=\emptyset$, when the retraction is the
identity of the empty space. Apply the
[indiscrete fibre criterion](artinian-indiscrete-fibres.md). $\blacksquare$
