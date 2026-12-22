---
value: true
status: lean
lean: instance
---
## Proof

Let $F$ and $G$ be nonempty closed subsets of $X^{\mathbb{N}}$, and take $x \in F$ and $y \in G$. Any two points of $X$ have a common lower bound, as shown in the proof that [$X$ is ultraconnected](../rectangular-histories-poset/ultraconnected.md). So for every $n \in \mathbb{N}$ we may choose $z_n \in X$ with $z_n \le x_n$ and $z_n \le y_n$. Let $z = (z_n)$. A basic neighbourhood of $z$ is a product $\prod_n U_n$ of open sets with $z_n \in U_n$. Each $U_n$ is an upper set, so it contains $x_n$ and $y_n$. Hence every neighbourhood of $z$ contains $x$ and $y$, and $z \in F \cap G$. $\blacksquare$
