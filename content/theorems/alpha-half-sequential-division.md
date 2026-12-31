---
name: 'Sequential division turns $\alpha_{1.5}$ into $\alpha_1$'
kind: general
concerns:
  properties: [alpha-1-5, alpha-1]
status: lean
lean: TopologyByExample.Alpha.SemitopologicalGroups.SeqDivision.one
---
## Statement

Let $G$ be a group with a topology such that $a_n b_n^{-1}\to xy^{-1}$
whenever $a_n\to x$ and $b_n\to y$. If $G$ has
[$\alpha_{1.5}$](../properties/alpha-1-5.md), it has
[$\alpha_1$](../properties/alpha-1.md).

## Proof

Taking $a_n=1$ shows that inversion is sequentially continuous.
Consequently multiplication is sequentially continuous too. This
suffices for the [topological group proof](alpha-1-5-group-implies-alpha-1.md).

In detail, let $S_n$ be countably infinite sets converging to $x$.
Enumerate $S_0$ injectively as $(t_j)$ and put
$D_n=\bigcup_{i\le n}S_i$. List all pairs $(n,z)$ with $z\in D_n$
once each as $(n_k,z_k)$. Choose $j_k\ge k$ recursively so the
products $w_k=z_kt_{j_k}$ are distinct. At each step left cancellation
rules out only finitely many choices.

The sets $R_n=\{w_k:n_k=n\}$ are disjoint and countably infinite.
Along the indices for $R_n$ the points $z_k$ enumerate $D_n$ without
repetition and tend to $x$. Since $t_{j_k}\to x$, each $R_n$ converges
to $xx$. Use $\alpha_{1.5}$ to obtain a set $A$ converging to $xx$
which contains all but finitely many members of $R_n$ for infinitely
many $n$.

Put $B=\{z_k:w_k\in A\}$. It contains all but finitely many members
of each $S_i$, by using any such $n\ge i$. Along the retained indices
$w_k\to xx$ by distinctness, so $z_k=w_kt_{j_k}^{-1}\to x$.
Thus $B$ is the required countably infinite subset of $\bigcup_i S_i$.
$\blacksquare$
