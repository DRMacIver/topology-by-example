---
name: "Submetrizability after attaching lines"
kind: transfer
operator: attached-lines
rule: iff-all
property: submetrizable
status: lean
lean: TopologyByExample.AttachedLines.submetrizableSpace_iff
---
## Statement

The space $L(X)$ with [attached lines](../operators/attached-lines.md)
is [submetrizable](../properties/submetrizable.md) if and only if $X$ is.

## Proof

*If $X$ is submetrizable.* Take a continuous injection $f$ of $X$ into a metric space
$M$, for instance the identity into a coarser metrizable topology.
Then $(x,t)\mapsto(f(x),t)$ is a continuous injection of $L(X)$ into
$M\times\mathbb R$. Pull back a product metric along it.

*If $L(X)$ is submetrizable.* A coarser metrizable topology restricts to one on the zero section. $\blacksquare$
