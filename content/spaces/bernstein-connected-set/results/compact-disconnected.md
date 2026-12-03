---
name: Compact subsets are totally disconnected
status: lean
lean: TopologyByExample.BernsteinPlane.isTotallyDisconnected_compact
---
## Statement

Every compact subset of $A$ is totally disconnected.

## Proof

Let $K \subseteq A$ be compact, and let $S \subseteq K$ be connected. Viewed in $\mathbb{R}^2$, $K$ is compact and hence closed, so the closure $\overline{S}$ of $S$ in $\mathbb{R}^2$ is a closed connected subset of $\mathbb{R}^2$ contained in $K \subseteq A$. If $S$ had at least two points, then $\overline{S}$ would be a nondegenerate closed connected subset of $\mathbb{R}^2$ disjoint from $\mathbb{R}^2 \setminus A$, contradicting that [every nondegenerate closed connected subset of $\mathbb{R}^2$ meets $\mathbb{R}^2 \setminus A$](complement-meets-continua.md). Thus every connected subset of $K$ has at most one point, so $K$ is totally disconnected. $\blacksquare$
