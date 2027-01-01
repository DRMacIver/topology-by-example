---
name: The closed extension is quasi-Polish iff the space is
kind: transfer
operator: closed-extension
rule: iff-all
property: quasi-polish
status: lean
lean: TopologyByExample.ClosedExtension.quasiPolishSpace_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) of $X$ is [quasi-Polish](../properties/quasi-polish.md) if and only if $X$ is.

## Proof

Combine [second countability](closed-extension-second-countable.md) with [complete quasi-metrizability](closed-extension-completely-quasi-metrizable.md) in both directions. $\blacksquare$
