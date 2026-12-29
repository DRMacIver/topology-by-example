---
name: Complements of open sets containing all lower points
order: 2
status: lean
lean: TopologyByExample.CantorBranchDouble.isCompact_countable_compl
---
## Statement

If $U$ is open and contains every $\ell_b$, then its complement
is countable and compact.

## Proof

For each $b$ choose $n_b$ with $L(b,n_b)\subseteq U$. By
[compactness of the Cantor set](../../cantor-set/index.md), finitely
many of the cylinders $[b|n_b]$ cover $C$. Let $F$ be the corresponding
finite set of branches and let $N=\max_{b\in F} n_b$.

For each $c$ choose $b\in F$ with $c\in[b|n_b]$. Then
$$
  H(c,N)\subseteq V(b,n_b)\subseteq U\cup H(b,0).
$$
This accounts for every upper point and all words of length at
least $N$, since every word extends to a branch. Also $s_k\in U$
for all $k\ge N$.

It follows that the complement of $U$ is covered by the finitely many
$H(b,0)$ with $b\in F$, the finitely many shorter words and the
$s_k$ with $k<N$. Each $H(b,0)$ is a convergent sequence together
with its limit, hence countable and compact. The complement of $U$
is a closed subset of this countable compact union. $\blacksquare$
