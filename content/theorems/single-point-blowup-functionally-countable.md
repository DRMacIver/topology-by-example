---
name: Functional countability and the single-point indiscrete blow-up
kind: transfer
operator: single-point-blowup
rule: iff-all
property: functionally-countable
status: lean
lean: TopologyByExample.FunctionallyCountable.singlePoint_iff
---
## Statement

The [single-point indiscrete blow-up](../operators/single-point-blowup.md)
of $X$ is [functionally countable](../properties/functionally-countable.md) if and only if $X$ is.

## Proof

Collapsing the enlarged fibre gives a surjection onto $X$.
By construction its open inverse images exhaust the open sets
of the blow-up. Apply the
[inducing surjection theorem](functionally-countable-inducing-surjections.md). $\blacksquare$
