---
name: 'The double-power-continuum indiscrete product and the weak Volterra property'
kind: transfer
operator: indiscrete-super-prod
rule: iff-all
property: weakly-volterra
status: lean
lean: TopologyByExample.IndiscreteProd.weaklyVolterra_iff
---
## Statement

The [double-power-continuum indiscrete product](../operators/indiscrete-super-prod.md) of $X$
is [weakly Volterra](../properties/weakly-volterra.md) if and only if $X$ is weakly Volterra.

## Proof

The projection onto $X$ is onto since the extra factor is nonempty.
Each nonempty open rectangle uses the whole indiscrete factor, so
all open sets are preimages of open sets in $X$.
Apply [invariance under inducing surjections](weakly-volterra-inducing-surjections.md). $\blacksquare$
