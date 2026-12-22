---
name: Scattered shared extensions
kind: transfer
operator: shared-extension
rule: iff-all
property: scattered
status: lean
lean: TopologyByExample.SharedExtension.scattered_iff
---
## Statement

The [shared extension](../operators/shared-extension.md) of $X$ is
scattered if and only if $X$ is scattered.

## Proof

Scatteredness passes to the original subspace. Conversely, any nonempty
subset containing an added point has that point isolated. All other
nonempty subsets have an isolated point by scatteredness of $X$.
$\blacksquare$
