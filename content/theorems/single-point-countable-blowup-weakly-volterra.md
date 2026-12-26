---
name: 'The countable single-point indiscrete blow-up and the weak Volterra property'
kind: transfer
operator: single-point-countable-blowup
rule: iff-all
property: weakly-volterra
status: lean
lean: TopologyByExample.SinglePointBlowUpBy.weaklyVolterra_iff
---
## Statement

The [countable single-point indiscrete blow-up](../operators/single-point-countable-blowup.md) of $X$
is [weakly Volterra](../properties/weakly-volterra.md) if and only if $X$ is weakly Volterra.

## Proof

Collapsing the expanded fibre gives a surjection onto $X$. The topology
of the expansion consists of inverse images of open subsets of $X$,
including when $X$ is empty.
Apply [invariance under inducing surjections](weakly-volterra-inducing-surjections.md). $\blacksquare$
