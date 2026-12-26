---
name: 'The continuum single-point indiscrete blow-up and the almost P property'
kind: transfer
operator: single-point-continuum-blowup
rule: iff-all
property: almost-p-space
status: lean
lean: TopologyByExample.SinglePointBlowUpBy.almostP_iff
---
## Statement

The [continuum single-point indiscrete blow-up](../operators/single-point-continuum-blowup.md) of $X$
is [an almost P-space](../properties/almost-p-space.md) if and only if $X$ is an almost P-space.

## Proof

Collapsing the expanded fibre gives a surjection onto $X$. The topology
of the expansion consists of inverse images of open subsets of $X$,
including when $X$ is empty.
Apply [invariance under inducing surjections](almost-p-space-inducing-surjections.md). $\blacksquare$
