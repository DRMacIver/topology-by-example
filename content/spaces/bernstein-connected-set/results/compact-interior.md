---
name: Compact subsets have empty interior
status: lean
lean: TopologyByExample.BernsteinPlane.interior_compact_eq_empty
---
## Statement

Every compact subset of $A$ has empty interior relative to $A$.

## Proof

Let $K \subseteq A$ be compact. Viewed in $\mathbb{R}^2$, $K$ is compact and hence closed. Suppose for contradiction that $K$ has nonempty interior relative to $A$; then there is an open set $U \subseteq \mathbb{R}^2$ with $\emptyset \ne U \cap A \subseteq K$. Because $A$ is [dense in $\mathbb{R}^2$](density.md), taking closures in $\mathbb{R}^2$ gives $U \subseteq \overline{U \cap A} \subseteq \overline{K} = K \subseteq A$. Thus $U$ is a nonempty open subset of $\mathbb{R}^2$ disjoint from $\mathbb{R}^2 \setminus A$, contradicting that $\mathbb{R}^2 \setminus A$ is also [dense in $\mathbb{R}^2$](density.md). $\blacksquare$
