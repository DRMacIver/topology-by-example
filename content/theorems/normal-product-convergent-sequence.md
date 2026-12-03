---
name: A convergent sequence in a normal product forces countable paracompactness
kind: general
status: lean
lean: TopologyByExample.countablyParacompactSpace_of_normalSpace_prod_of_tendsto
concerns:
  properties: [normal, countably-paracompact]
references:
  - source: handbook-set-theoretic-topology
    locator: Chapter 18, Corollary 4.3, p. 802
    note: related normal-product criterion
---
## Statement

Let $X$ and $Y$ be spaces with $Y$ [T₁](../properties/t1.md), and suppose a sequence $(y_n)_{n \in \mathbb{N}}$ in $Y$ converges to a point $z \in Y$ with $y_n \ne z$ for every $n$. If $X \times Y$ is [normal](../properties/normal.md), then $X$ is [countably paracompact](../properties/countably-paracompact.md).

## Proof

Let $(F_n)_{n \in \mathbb{N}}$ be a decreasing sequence of closed subsets of $X$ with $\bigcap_{n \in \mathbb{N}} F_n = \emptyset$. Set
$$A = \bigcup_{n \in \mathbb{N}} (F_n \times \{y_n\}), \qquad B = X \times \{z\}.$$
Because $Y$ is T₁, every singleton $\{y_n\}$ and $\{z\}$ is closed in $Y$, so $B$ and each $F_n \times \{y_n\}$ are closed in $X \times Y$. The family $\{F_n \times \{y_n\} : n \in \mathbb{N}\}$ is locally finite: given $(x, y) \in X \times Y$, choose $N \in \mathbb{N}$ with $x \notin F_N$; since the sets $F_n$ decrease, the open neighbourhood $(X \setminus F_N) \times Y$ of $(x, y)$ misses $F_n \times \{y_n\}$ for every $n \ge N$. Therefore $A$ is closed in $X \times Y$. Moreover, $A \cap B = \emptyset$ because $y_n \ne z$ for all $n$.

By normality of $X \times Y$, there are disjoint open sets $U, W \subseteq X \times Y$ with $A \subseteq U$ and $B \subseteq W$; in particular $\overline{U} \cap B = \emptyset$. For each $n \in \mathbb{N}$, define $G_n = \{x \in X : (x, y_n) \in U\}$. Each $G_n$ is open in $X$ (as the preimage of $U$ under the continuous map $x \mapsto (x, y_n)$) and satisfies $F_n \subseteq G_n$.

Suppose for a contradiction that some $x \in X$ belongs to $\bigcap_{n \in \mathbb{N}} \overline{G_n}$. By continuity of $x' \mapsto (x', y_n)$, we have $(x, y_n) \in \overline{U}$ for every $n \in \mathbb{N}$. Because $(x, y_n) \to (x, z)$ in $X \times Y$ and $\overline{U}$ is closed, it follows that $(x, z) \in \overline{U} \cap B$, a contradiction. Thus $\bigcap_{n \in \mathbb{N}} \overline{G_n} = \emptyset$, and $X$ is countably paracompact by the [closed-sequence criterion](countably-paracompact-closed-sequence-criterion.md). $\blacksquare$
