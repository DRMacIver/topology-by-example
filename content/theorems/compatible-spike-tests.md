---
name: Compatible finite tests at spikes
kind: general
concerns: {properties: [countably-metacompact, embeds-in-w-group]}
status: lean
lean: TopologyByExample.MarkedSupports.compatible
---
## Statement

For each $n\in\mathbb N$ and $t\in\mathbb R$ let $B(n,t)$ be a finite
subset of $\mathbb R$. There are pairs $(n_k,t_k)$ with $k\le n_k<t_k$
such that $t_j\notin B(n_k,t_k)$ for every $j\ne k$.

## Proof

For each $n$, apply the $\Delta$-system lemma to the finite sets
$B(n,t)$ indexed by $t>n$. Obtain an uncountable set $A_n$ of
indices and a finite set $R_n$ such that any two sets with distinct
indices in $A_n$ have intersection $R_n$. To see this lemma, first
pass to an uncountable family of sets of fixed size. If one element
belongs to uncountably many sets, restrict to those sets, remove the
element and use induction on the size, then put it back in the root.
Otherwise each element belongs to only countably many sets. An
uncountable pairwise disjoint family can then be chosen by recursion
through $\omega_1$, since the sets chosen at earlier stages together
rule out only countably many indices.

Choose the pairs successively, with $n_k$ strictly increasing,
$t_k\in A_{n_k}$ and all $t_k$ outside the countable union of the roots.
At a new level $n_k$ avoid the finitely many coordinates in the earlier
tests. Each earlier $t_j$ also rules out at most one index $t\in A_{n_k}$
by the condition $t_j\notin B(n_k,t)$, since $t_j\notin R_{n_k}$.
Thus the choices are possible. $\blacksquare$
