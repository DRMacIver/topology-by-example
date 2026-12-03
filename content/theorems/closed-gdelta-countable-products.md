---
name: Closed G-delta sets in countable products
kind: general
status: lean
lean: TopologyByExample.isGδ_closed_pi_of_finite_initial_products
references:
  - {source: heath-michael-1971, locator: "Proposition 2.1, pp. 185–186"}
---
## Statement

Let $(X_n)_{n \in \mathbb{N}}$ be a sequence of topological spaces. Suppose every closed subset of each finite initial product $\prod_{j < n} X_j$ ($n \in \mathbb{N}$) is a $G_\delta$ set. Then every closed subset of $\prod_{n \in \mathbb{N}} X_n$ is a $G_\delta$ set.

## Proof

Put $X = \prod_{n \in \mathbb{N}} X_n$, and for each $n \in \mathbb{N}$ let $r_n : X \to \prod_{j < n} X_j$ be the projection onto the first $n$ coordinates. Let $F \subseteq X$ be closed and set $U = X \setminus F$. For each $n \in \mathbb{N}$, let $V_n$ be the union of all open subsets $W \subseteq \prod_{j < n} X_j$ such that $r_n^{-1}(W) \subseteq U$. Then $V_n$ is open and $r_n^{-1}(V_n) \subseteq U$.

Conversely, every point of $U$ has a basic open neighbourhood in the product topology restricting only finitely many coordinates; all of those coordinates lie below some $n \in \mathbb{N}$, so the neighbourhood has the form $r_n^{-1}(W)$ for an open $W \subseteq \prod_{j < n} X_j$ with $r_n^{-1}(W) \subseteq U$, and hence lies in $r_n^{-1}(V_n)$. Therefore
$$U = \bigcup_{n \in \mathbb{N}} r_n^{-1}(V_n), \qquad F = \bigcap_{n \in \mathbb{N}} r_n^{-1}\!\left(\left(\prod_{j < n} X_j\right) \setminus V_n\right).$$
By hypothesis, each closed complement $(\prod_{j < n} X_j) \setminus V_n$ is a $G_\delta$ set. Because $r_n$ is continuous, its preimage is a $G_\delta$ set in $X$, and hence the countable intersection $F$ is a $G_\delta$ set in $X$. $\blacksquare$
