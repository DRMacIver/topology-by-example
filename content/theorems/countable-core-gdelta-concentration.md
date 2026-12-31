---
name: 'Concentration on a countable set passes from open sets to unions of $G_\delta$ sets'
kind: general
concerns:
  properties: [lindelof-gdelta-modification, lindelof]
status: lean
lean: TopologyByExample.NodecMartin.concentration
---
## Statement

Let $Q$ be a countable subset of a space $X$, and let $\kappa$ be an
infinite cardinal with $\kappa^+<\mathfrak b$, where $\mathfrak b$ is
the [bounding number](../axioms/bounding-number-aleph-one.md).
Suppose that $|X\setminus U|\le\kappa$ for every open set
$U\supseteq Q$. If $\mathcal G$ is a family of $G_\delta$ subsets of $X$
with $Q\subseteq\bigcup\mathcal G$, then
$|X\setminus\bigcup\mathcal G|\le\kappa$.

## Proof

If $Q$ is empty, then $|X|\le\kappa$, since $\varnothing$ is an
open set containing $Q$. Otherwise write
$Q=\{q_i:i\in\mathbb N\}$. For each $i$ choose a member $\bigcap_j U_{ij}$ of $\mathcal G$
containing $q_i$, with the $U_{ij}$ open. Suppose a set $E$ of size $\kappa^+$ is
disjoint from $\bigcup\mathcal G$. For $x\in E$, choose $f_x(i)$ with
$x\notin U_{i,f_x(i)}$.

Since $|E|<\mathfrak b$, one $g$ eventually bounds all $f_x$.
Then $g_k(i)=\max(k,g(i))$ pointwise bounds $f_x$ for some $k$
depending on $x$, by increasing $k$ to handle the finitely many
exceptions. The open sets

$$W_k=\bigcup_i\bigcap_{j\le g_k(i)} U_{ij}$$

all contain $Q$. If $g_k$ bounds $f_x$ pointwise, then $x\notin W_k$,
so the complements of the $W_k$ cover $E$. Each has cardinality at
most $\kappa$, and hence so does their union, contradicting
$|E|=\kappa^+$. $\blacksquare$
