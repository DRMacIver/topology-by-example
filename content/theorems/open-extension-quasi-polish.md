---
name: The open extension is quasi-Polish iff the space is
kind: transfer
operator: open-extension
rule: iff-all
property: quasi-polish
status: lean
lean: TopologyByExample.OpenExtension.quasiPolishSpace_iff
---
## Statement

The [open extension](../operators/open-extension.md) of $X$ is [quasi-Polish](../properties/quasi-polish.md) if and only if $X$ is.

## Proof

Combine [second countability](open-extension-second-countable.md) with [complete quasi-metrizability](open-extension-completely-quasi-metrizable.md) in both directions. $\blacksquare$
