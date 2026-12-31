---
name: 'Countably compact inverse images of sequentially closed sets'
kind: general
concerns:
  properties: [compact, delta-set-space, sigma-discrete, countably-compact, sequential]
status: lean
lean: TopologyByExample.CompactRefinements.preimage_countablyCompact
---
## Statement

Let $X$ be a [$\Delta$-space](../properties/delta-set-space.md) or a
[$\sigma$-discrete space](../properties/sigma-discrete.md). Let $A$
be sequentially closed in $X$. For each continuous map $f:K\to X$
from a [compact](../properties/compact.md) space, $f^{-1}A$ is
[countably compact](../properties/countably-compact.md).

## Proof

Let $(t_n)$ be a sequence in $f^{-1}A$. Its cluster set $L$ is closed
in $K$, so $Z=f[L]$ is compact. For every subsequence of $(f(t_n))$,
the corresponding subsequence of $(t_n)$ has a cluster point in $K$.
This point belongs to $L$ and its image is a cluster point of the
image subsequence.

By [subsequence selection](compact-clusters-subsequence-selection.md),
some subsequence of $(f(t_n))$ converges to a point of $Z$. This limit
belongs to $A$. Its preimage in $L$ supplies a cluster point of the
original sequence in $f^{-1}A$. $\blacksquare$
