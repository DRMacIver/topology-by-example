---
value: true
status: lean
lean: instance
---
## Proof

Suppose a continuous function $f : \Lambda \to \mathbb{R}$ is unbounded above. Since $\mathbb{R} \setminus \mathbb{N}$ is dense in $\mathbb{R}$ and $\mathbb{R}$ is dense in $\Lambda$, the set $\mathbb{R} \setminus \mathbb{N}$ is dense in $\Lambda$. Hence for each $n \in \mathbb{N}$ there is a point $x_n \in \mathbb{R} \setminus \mathbb{N}$ with $f(x_n) > n$.

Let $A = \{x_n : n \in \mathbb{N}\} \subseteq \mathbb{R}$. The set $A$ is closed in $\mathbb{R}$: if $y \in \overline{A}^{\,\mathbb{R}} \setminus A$, then there is a sequence in $A$ converging to $y$ in $\mathbb{R}$, which must have unbounded indices and therefore a subsequence $x_{n_k} \to y$ with $n_k \to \infty$; by continuity of $f$, $f(x_{n_k}) \to f(y)$, contradicting $f(x_{n_k}) > n_k \to \infty$.

Since $A$ and $\mathbb{N}$ are disjoint closed subsets of the normal space $\mathbb{R}$, their closures in $\beta\mathbb{R}$ are disjoint because [disjoint closed sets in a normal space have disjoint compactification hulls](../../theorems/disjoint-stone-cech-hulls.md). Thus $\overline{A}^{\,\beta\mathbb{R}}$ is disjoint from $H$ and therefore lies in $\Lambda$. As a closed subset of $\beta\mathbb{R}$, $\overline{A}^{\,\beta\mathbb{R}}$ is compact, so $f$ is bounded on $\overline{A}^{\,\beta\mathbb{R}}$, contradicting $f(x_n) > n$.

Applying the same argument to $-f$ shows that $f$ is also bounded below. $\blacksquare$
