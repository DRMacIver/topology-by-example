---
name: 'A convergent sequence in one factor strengthens $\alpha_{1.5}$ in the other'
kind: transfer
operator: product
clauses:
  - [~result.alpha-1-5, ~arg2.has-nontrivial-convergent-sequence, arg1.alpha-1]
exchange: true
status: lean
lean: TopologyByExample.Alpha.one_of_half_prod
---
## Statement

If $X\times Y$ has [$\alpha_{1.5}$](../properties/alpha-1-5.md) and
$Y$ has a [convergent sequence of distinct points](../properties/has-nontrivial-convergent-sequence.md),
then $X$ has [$\alpha_1$](../properties/alpha-1.md). The same holds
with the factors exchanged.

## Proof

Take distinct $y_k\to y$ in $Y$. Given countably infinite sets $S_i$
converging to $x$ in $X$, let $D_n=\bigcup_{i\le n}S_i$. Enumerate the
pairs $(n,z)$ with $z\in D_n$ without repetition as $(n_k,z_k)$. Put
$$R_n=\{(z_k,y_k):n_k=n\}.$$
These sets are pairwise disjoint. Each converges to $(x,y)$ since its
first coordinates enumerate $D_n$ without repetition and the second
coordinates form a subsequence of $(y_k)$.

Choose a converging set in their union containing almost all of $R_n$
for infinitely many $n$. Its projection to $X$ converges to $x$ and
contains almost all of each $S_i$, since some such $n$ is at least $i$.
The projection is therefore countably infinite. Exchanging coordinates
is a homeomorphism. $\blacksquare$
