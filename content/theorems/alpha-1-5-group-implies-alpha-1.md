---
name: 'In a topological group $\alpha_{1.5}$ implies $\alpha_1$'
kind: implication
hypotheses: [admits-topological-group-structure, alpha-1-5]
conclusion: alpha-1
status: lean
lean: TopologyByExample.Alpha.one_of_group
lean_proof: "@TopologyByExample.Alpha.one_of_group X t h1 h2"
---
## Statement

Every [$\alpha_{1.5}$](../properties/alpha-1-5.md) space admitting a
[compatible topological group structure](../properties/admits-topological-group-structure.md)
has [$\alpha_1$](../properties/alpha-1.md).

## Proof

Let $S_i$ be countably infinite sets converging to $x$. Enumerate
$S_0$ without repetition as $(t_j)$, so $t_j\to x$.

For each $n$ make a separate copy of $D_n=\bigcup_{i\le n}S_i$.
Enumerate all pairs $(n,z)$ with $z\in D_n$ without repetition as
$(n_k,z_k)$. Choose $j_k\ge k$ successively so that the products
$w_k=z_kt_{j_k}$ are all distinct. Left cancellation gives infinitely
many choices at each step.

The sets $R_n=\{w_k:n_k=n\}$ are pairwise disjoint and countably
infinite. Each converges to $xx$, since the corresponding $z_k$
enumerate $D_n$ without repetition, $t_{j_k}\to x$ and multiplication
is continuous. By $\alpha_{1.5}$ there is a set $A$ converging to
$xx$ which contains almost all of $R_n$ for infinitely many $n$.

Take $B=\{z_k:w_k\in A\}$. For each $i$ choose one of these $n$
with $n\ge i$. Since $S_i\subseteq D_n$, the set $B$ contains
almost all of $S_i$. Along the indices with $w_k\in A$, we have
$w_k\to xx$ by distinctness. Thus $z_k=w_kt_{j_k}^{-1}\to x$.
It follows that $B$ converges to $x$. $\blacksquare$
