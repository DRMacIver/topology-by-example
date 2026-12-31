---
name: 'Idempotence of sequential closure in $\alpha_4$ groups'
kind: general
concerns:
  properties: [alpha-4, admits-topological-group-structure, sequential]
status: lean
lean: TopologyByExample.Alpha.isSeqClosed_seqClosure_of_group
---
## Statement

In a [topological group](../properties/admits-topological-group-structure.md)
with [$\alpha_4$](../properties/alpha-4.md), the set of limits of sequences
in any given set $A$ is sequentially closed.

## Proof

Suppose $p_n\to x$ and $s_{nm}\to p_n$ as $m\to\infty$, with
$s_{nm}\in A$. For each $n$ the sequence $s_{nm}p_n^{-1}$ converges
to the identity. By the [diagonal selection](alpha-4-subsequence-diagonal.md),
there are strictly increasing $n_k$ and indices $m_k$ such that
$s_{n_k m_k}p_{n_k}^{-1}\to 1$. Multiplying on the right by
$p_{n_k}\to x$ gives $s_{n_k m_k}\to x$. $\blacksquare$
