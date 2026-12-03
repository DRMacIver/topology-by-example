---
name: Rectangles in countable closed covers
kind: general
status: lean
lean: TopologyByExample.exists_rectangle_subset_closed_cover
concerns:
  properties: [countably-metacompact]
---
## Statement

Let $X$ be a topological space, and let $e : \mathbb{R}^2 \to X$ be a map such that $x \mapsto e(x, y)$ is continuous for every $y \in \mathbb{R}$ and $y \mapsto e(x, y)$ is continuous for every $x \in \mathbb{R}$. If $X = \bigcup_{n \in \mathbb{N}} C_n$ with each $C_n$ closed in $X$, then there exist $n \in \mathbb{N}$ and nonempty open subsets $U, V \subseteq \mathbb{R}$ such that $U \times V \subseteq e^{-1}(C_n)$.

## Proof

For each fixed $x \in \mathbb{R}$, the vertical map $y \mapsto e(x, y)$ is continuous, so the sets $\{y \in \mathbb{R} : e(x, y) \in C_n\}$ ($n \in \mathbb{N}$) form a countable closed cover of $\mathbb{R}$. By the Baire category theorem, some $\{y \in \mathbb{R} : e(x, y) \in C_n\}$ has nonempty interior, and therefore contains a nonempty open interval $J$ with rational endpoints.

For each $n \in \mathbb{N}$ and each nonempty open interval $J \subseteq \mathbb{R}$ with rational endpoints, put
$$E_{n, J} = \{x \in \mathbb{R} : e(x, y) \in C_n \text{ for every } y \in J\} = \bigcap_{y \in J} \{x \in \mathbb{R} : e(x, y) \in C_n\}.$$
Each $E_{n, J}$ is closed in $\mathbb{R}$, being an intersection of closed preimages of $C_n$ under the continuous horizontal maps $x \mapsto e(x, y)$. By the first paragraph, these countably many closed sets $E_{n, J}$ cover $\mathbb{R}$. Applying the Baire category theorem a second time yields a pair $(n, J)$ such that $E_{n, J}$ contains a nonempty open set $U \subseteq \mathbb{R}$. Then $U \times J \subseteq e^{-1}(C_n)$. $\blacksquare$
