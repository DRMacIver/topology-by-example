---
name: Compact subsets are totally disconnected
status: lean
lean: TopologyByExample.OscillatoryGraph.isTotallyDisconnected_of_isCompact
order: 3
---
## Statement

Every compact subset of $G$ is totally disconnected. In particular every
compact connected subset has at most one point.

## Proof

First let $K\subseteq G$ be compact and connected. If $K$ contained two distinct
points, its projection onto the real line would contain a nondegenerate closed
interval $[a,b]$. The continuous bijection $\pi|_K:K\to\pi(K)$ is a homeomorphism,
since $K$ is compact and its image is Hausdorff. Its inverse is $x\mapsto(x,g(x))$,
so $g$ would be continuous on $[a,b]$. An interior rational point contradicts the
[description of the continuity points](continuity-points.md).

Now let $K\subseteq G$ be compact and let $S\subseteq K$ be connected. Its closure
in $G$ is a compact connected subset of $K$, hence has at most one point by the
preceding argument. Thus $S$ has at most one point, proving total disconnectedness.
$\blacksquare$
