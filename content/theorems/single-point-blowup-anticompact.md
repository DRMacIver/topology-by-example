---
name: A single-point indiscrete blow-up is anticompact iff the space is
kind: transfer
operator: single-point-blowup
rule: iff-all
property: anticompact
status: lean
lean: TopologyByExample.SinglePointBlowUp.anticompactSpace_iff
---
## Statement

The [single-point indiscrete blow-up](../operators/single-point-blowup.md) $\operatorname{BlowUp}_1(X)$ [is anticompact](../properties/anticompact.md) if and only if $X$ does.

## Proof

The inclusion $X \hookrightarrow \operatorname{BlowUp}_1(X)$ is an embedding and the retraction is at most two-to-one, so compact sets are finite in $\operatorname{BlowUp}_1(X)$ if and only if they are finite in $X$. $\blacksquare$
