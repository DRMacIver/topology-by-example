---
name: 'Every $k_{\omega,1}$-space is hemicompact'
kind: implication
hypotheses: [k-omega-1-space]
conclusion: hemicompact
status: lean
lean: TopologyByExample.CompactTests.omega_hemi_of_arbitrary
cross_ids:
  pi-base: [T000321]
---
## Statement

Every [$k_{\omega,1}$-space](../properties/k-omega-1-space.md) is [hemicompact](../properties/hemicompact.md).

## Proof

Take an increasing compact cover $(K_n)$ detecting closedness. Let $S_n$
be the intersection of all open sets containing $K_n$. Each $S_n$ is
compact, since finitely many members of any open cover suffice to
cover $K_n$ and their union then contains $S_n$.

If a compact set $A$ lies in none of the $S_n$, choose
$x_n\in A\setminus S_n$. An open set contains $K_n$ and misses $x_n$,
so $\overline{\{x_n\}}$ misses $K_n$. For each $m$ put
$$
F_m=\bigcup_{n\ge m}\overline{\{x_n\}}.
$$
Only terms with $n<i$ can meet $K_i$, so each $F_m$ has closed trace on
every $K_i$ and hence is closed. The complements of the $F_m$ form an
increasing open cover, since $F_i$ misses $K_i$. No member covers $A$,
as $x_m\in A\cap F_m$. This contradicts compactness. $\blacksquare$
