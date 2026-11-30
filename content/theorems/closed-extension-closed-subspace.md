---
name: A space is a closed subspace of its closed extension
kind: general
status: lean
lean: TopologyByExample.ClosedExtension.isClosedEmbedding_some
concerns:
  operators: [closed-extension]
---
## Statement

Let $X^+ = X \cup \{p\}$ be the [closed extension](../operators/closed-extension.md)
of a space $X$. Then $X$ is a closed subset of $X^+$, and the subspace topology
that $X^+$ induces on $X$ is the topology of $X$. That is, the inclusion
$X \to X^+$ is a closed embedding.

## Proof

The complement of $X$ is $\{p\}$, which is open, so $X$ is closed. The trace on
$X$ of an open set of $X^+$ is either empty or a set $U$ open in $X$, and every
$U$ open in $X$ is the trace of the open set $U \cup \{p\}$. So the subspace
topology on $X$ is its own topology. $\blacksquare$
