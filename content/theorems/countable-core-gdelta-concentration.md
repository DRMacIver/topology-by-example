---
name: 'Concentration on a countable set survives the Gδ modification'
kind: general
concerns:
  properties: [lindelof-gdelta-modification, lindelof]
status: lean
lean: TopologyByExample.NodecMartin.concentration
---
## Statement

Let $Q$ be a countable subset of a space $X$. Suppose $\kappa$
is infinite, $\kappa^+<\mathfrak b$ and every open superset of
$Q$ misses at most $\kappa$ points of $X$. Then every union of
$G_\delta$ sets containing $Q$ also misses at most $\kappa$ points.

## Proof

If $Q$ is empty, $|X|\le\kappa$ already. Otherwise write
$Q=\{q_i:i\in\mathbb N\}$. From the proposed union choose a
$G_\delta$ set $\bigcap_j U_{ij}$ containing each $q_i$, with
the $U_{ij}$ open. Suppose a set $E$ of size $\kappa^+$ misses
the whole union. For $x\in E$, choose $f_x(i)$ with
$x\notin U_{i,f_x(i)}$.

Since $|E|<\mathfrak b$, one $g$ eventually bounds all $f_x$.
Then $g_k(i)=\max(k,g(i))$ pointwise bounds $f_x$ for some $k$
depending on $x$, by increasing $k$ to handle the finitely many
exceptions. The open sets

$$W_k=\bigcup_i\bigcap_{j\le g_k(i)} U_{ij}$$

all contain $Q$, and their complements cover $E$. But those
complements have cardinality at most $\kappa$, so their union
has cardinality at most $\kappa$. $\blacksquare$
