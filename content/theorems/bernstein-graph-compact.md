---
name: Compact subsets of the partial Bernstein graph are countable
kind: general
status: lean
lean: TopologyByExample.BernsteinGraph.compact_countable
concerns:
  properties: [compact, countable]
---
## Statement

Let $Y$ be a nonempty second countable T₀ space and
$G\subseteq\mathbb R\times Y$ the
[partial Bernstein graph](bernstein-graph-meets.md). Every compact subset
of $G$ is countable.

## Proof

Let $q$ be the first projection. Each uncountable closed set $C$ in the
line contains one of the reserved points $b_\alpha$, which lies outside
$q(G)$ since it differs from every $a_\beta$.

If $P\subseteq G$ is compact, $q(P)$ is compact and hence closed in
$\mathbb R$. Thus $q(P)$ is countable. The points $a_\alpha$ are pairwise
distinct, so $q$ is injective on $G$ and $P$ is also countable.
$\blacksquare$
