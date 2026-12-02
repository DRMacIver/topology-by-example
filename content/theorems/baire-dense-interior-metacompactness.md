---
name: A Baire obstruction from dense interiors of traces
kind: general
concerns: {properties: [countably-metacompact]}
status: lean
lean: TopologyByExample.not_countablyMetacompactSpace_of_dense_interiors
---
## Statement

Let $X$ be a topological space, let $Y$ be a nonempty Baire space, and let
$e:Y\to X$ be a map of sets. Suppose $(F_n)_{n\in\mathbb N}$ is a
decreasing sequence of closed subsets of $X$ with empty intersection. If,
for each $n$ and every open $U\supseteq F_n$, the interior in $Y$ of
$e^{-1}(U)$ is dense in $Y$, then $X$ is not countably metacompact.

## Proof

If $X$ were countably metacompact, the decreasing closed sets would admit open
supersets $G_n$ with empty intersection. The interiors of $e^{-1}(G_n)$ are
dense open subsets of the nonempty Baire space $Y$, so some point $y$ belongs
to all of them. Then $e(y)$ belongs to every $G_n$, a contradiction.
$\blacksquare$
