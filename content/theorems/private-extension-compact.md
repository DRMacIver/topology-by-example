---
name: Compactness in a private extension
kind: transfer
operator: private-extension
rule: iff-all
property: compact
status: lean
lean: TopologyByExample.PrivateExtension.compact_iff
---
## Statement

The [private extension](../operators/private-extension.md) is compact
if and only if $X$ is compact.

## Proof

For each compact $K\subseteq X$, the expansion $E(K)$ is compact.
Indeed any open cover has a finite subfamily covering $K$, and this
subfamily also covers the leaves of every point of $K$. Take $K=X$.
The reverse implication follows by projection. $\blacksquare$
