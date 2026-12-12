---
name: Anticompactness and closed extensions
kind: transfer
operator: closed-extension
rule: iff-all
property: anticompact
status: lean
lean: TopologyByExample.ClosedExtension.anticompact_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+$ is [anticompact](../properties/anticompact.md) if and only if $X$ is anticompact.

## Proof

Compact subsets of $X$ remain compact in the extension, giving one implication. Conversely, every compact subset of the extension intersects the closed subspace $X$ in a compact set. If $X$ is anticompact, this trace is finite and there is at most one other point. $\blacksquare$
