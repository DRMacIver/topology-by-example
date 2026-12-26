---
name: 'The continuum single-point indiscrete blow-up and the Volterra property'
kind: transfer
operator: single-point-continuum-blowup
rule: iff-all
property: volterra
status: lean
lean: TopologyByExample.SinglePointBlowUpBy.volterra_iff
---
## Statement

The [continuum single-point indiscrete blow-up](../operators/single-point-continuum-blowup.md) of $X$
is [Volterra](../properties/volterra.md) if and only if $X$ is Volterra.

## Proof

Collapsing the expanded fibre gives a surjection onto $X$. The topology
of the expansion consists of inverse images of open subsets of $X$,
including when $X$ is empty.
Apply [invariance under inducing surjections](volterra-inducing-surjections.md). $\blacksquare$
