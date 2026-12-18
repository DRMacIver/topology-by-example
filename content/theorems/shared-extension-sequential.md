---
name: Sequentiality of shared extensions
kind: transfer
operator: shared-extension
rule: iff-all
property: sequential
status: lean
lean: TopologyByExample.SharedExtension.sequential_iff
---
## Statement

The [shared extension](../operators/shared-extension.md) is sequential
if and only if $X$ is sequential.

## Proof

Suppose $X$ is sequential. A sequentially closed set $S$ in the
extension has closed trace on $X$. If $x\in X$ lies outside $S$, so
do its leaf and all shared points, since the constant sequence at any
of them converges to $x$. This makes the complement of $S$ open.
Conversely, sequentiality passes to the closed subspace $X$.
$\blacksquare$
