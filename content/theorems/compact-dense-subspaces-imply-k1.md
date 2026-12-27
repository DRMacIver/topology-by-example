---
name: 'Dense compact subsets and compact coherence'
kind: general
concerns:
  properties: [compact, k1-space]
status: lean
lean: TopologyByExample.compactlyCoherent_of_compact_dense
---
## Statement

If every subspace of $X$ has a [compact](../properties/compact.md)
subset dense in that subspace, then $X$ is a
[$k_1$-space](../properties/k1-space.md).

## Proof

Suppose $A\subseteq X$ has relatively closed intersection with
each compact subspace. Choose a compact $K\subseteq A$ dense in $A$.
For $x\in\overline A=\overline K$, consider the compact subspace
$K\cup\{x\}$. Its intersection with $A$ is closed there and
contains $K$, so must contain $x$. Hence $A$ is closed. $\blacksquare$
