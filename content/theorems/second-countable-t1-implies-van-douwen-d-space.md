---
name: Second-countable T₁ spaces are D-spaces
kind: implication
hypotheses: [second-countable, t1]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.TargetSpaceClosures.vanDouwenDSpace_of_secondCountable_t1
---
## Statement

Every [second-countable](../properties/second-countable.md) [$T_1$](../properties/t1.md) space is a [D-space in the sense of van Douwen](../properties/van-douwen-d-space.md).

## Proof

Let $X$ be a second-countable $T_1$ space and let $N$ be a neighbourhood assignment on $X$. Fix a countable basis $\{B_k : k \in \mathbb{N}\}$ for $X$ (if $X$ is empty, $D = \emptyset$ works). For each $k$, set $S_k = \{x \in B_k : B_k \subseteq N(x)\}$, and define $d_k$ recursively: if $S_k$ is not contained in $\bigcup_{j < k} N(d_j)$ (taking the union over those $j < k$ where $d_j$ was chosen), pick $d_k \in S_k \setminus \bigcup_{j < k} N(d_j)$; otherwise omit stage $k$. Let $D$ be the set of chosen points $d_k$.

For any $x \in X$, some basic open set $B_k$ satisfies $x \in B_k \subseteq N(x)$, so $x \in S_k$. Either $x \in N(d_j)$ for some $j < k$, or stage $k$ picks a point $d_k \in S_k$, in which case $x \in B_k \subseteq N(d_k)$. Hence $\bigcup_{d \in D} N(d) = X$. Moreover, for any $d_k \in D$, no point $d_m$ with $m > k$ lies in $N(d_k)$ by construction, so $N(d_k) \cap D \subseteq \{d_0, \dots, d_k\}$ is finite. Since $\{N(d) : d \in D\}$ covers $X$ and singletons are closed in a $T_1$ space, every point of $X$ has an open neighbourhood meeting $D$ in a finite set, whence $D$ is closed and discrete. $\blacksquare$
