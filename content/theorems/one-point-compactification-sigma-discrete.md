---
name: 'σ-discreteness of the one-point compactification'
kind: transfer
operator: one-point-compactification
rule: iff-all
property: sigma-discrete
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.onePoint_iff
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md)
of $X$ is [σ-discrete](../properties/sigma-discrete.md) if and only if $X$ is.

## Proof

Restrict a countable discrete cover to $X$ for one direction. Conversely,
adjoin the singleton at infinity to a countable cover of $X$ by discrete
sets. Each of the old sets is still discrete since $X$ embeds in the
compactification. $\blacksquare$
