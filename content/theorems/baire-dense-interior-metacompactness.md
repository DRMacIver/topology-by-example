---
name: A Baire obstruction from dense interiors of traces
kind: general
concerns: {properties: [countably-metacompact]}
status: lean
lean: TopologyByExample.not_countablyMetacompactSpace_of_dense_interiors
---
## Statement

Let $X$ be a topological space, let $Y$ be a nonempty [Baire space](../properties/baire.md), and let $e : Y \to X$ be any function (not necessarily continuous). Suppose $(F_n)_{n \in \mathbb{N}}$ is a decreasing sequence of closed subsets of $X$ with $\bigcap_{n \in \mathbb{N}} F_n = \emptyset$. If, for every $n \in \mathbb{N}$ and every open set $U \subseteq X$ containing $F_n$, the interior in $Y$ of $e^{-1}(U)$ is dense in $Y$, then $X$ is not [countably metacompact](../properties/countably-metacompact.md).

## Proof

Suppose for contradiction that $X$ is countably metacompact. Then the decreasing sequence of closed sets $(F_n)_{n \in \mathbb{N}}$ admits [open supersets $G_n \supseteq F_n$ with empty intersection](countably-metacompact-decreasing-closed-sets.md). By hypothesis, for each $n \in \mathbb{N}$ the interior $\operatorname{int}_Y(e^{-1}(G_n))$ is a dense open subset of $Y$. Because $Y$ is a nonempty Baire space, the countable intersection $\bigcap_{n \in \mathbb{N}} \operatorname{int}_Y(e^{-1}(G_n))$ is dense in $Y$ and therefore nonempty. Pick $y$ in this intersection; then $y \in e^{-1}(G_n)$, so $e(y) \in G_n$, for every $n \in \mathbb{N}$, contradicting $\bigcap_{n \in \mathbb{N}} G_n = \emptyset$. $\blacksquare$
