---
value: false
status: lean
lean: TopologyByExample.MarkerSum.MarkerDoubleSum.not_countableHomeomorphismGroup
---
## Proof

We find continuum many homeomorphisms. For $k \in \mathbb{N}$ let $S_k$ be the set of $x \in W$ for which the coordinate $x_k$ at the $k$-th child of the root has the form $(0, (a, b))$ with $a \in E$ and first coordinate $a_0 = 1$. Each $S_k$ is nonempty. It is clopen, since $a_0$ takes values in $\{0\} \cup \{2^{-j} : j \in \mathbb{N}\}$, where $1$ is isolated. The sets $S_k$ are pairwise disjoint, since a point of $S_k$ has $x_\varnothing = a_\varnothing(k)$. They form a locally finite family, since $\lVert x_k \rVert \ge 1$ on $S_k$ and $\sum_k \lVert x_k \rVert < \infty$ for each $x \in W$. Hence for every $A \subseteq \mathbb{N}$ the set $C_A = \bigcup_{k \in A} S_k$ is clopen.

Let $\sigma_A$ be the homeomorphism of $W \times \{0, 1\}$ that replaces $(x, i)$ by $(x, 1 - i)$ when $x \in C_A$ and fixes it otherwise. It is an involution and changes the norm by at most $1$. Hence the map of $X$ that fixes $p$ and sends $F(y)$ to $F(\sigma_A(y))$ is a homeomorphism. Different sets $A$ give different homeomorphisms. $\blacksquare$
