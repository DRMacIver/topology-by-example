---
name: Cardinality
status: lean
lean: TopologyByExample.UltrafilterCardinalities.stoneCech
order: 10
---
## Statement

The space has cardinality $2^{\mathfrak c}$.

## Proof

An ultrafilter is a family of subsets of $\mathbb N$, so there are at most $2^{\mathfrak c}$ ultrafilters.

For the reverse bound, let $D$ be the countable set of pairs $(F,H)$, where $F$ is a finite subset of $\mathbb N$ and $H$ is a finite family of finite subsets of $\mathbb N$. For each $A\subseteq\mathbb N$ put
$$B_A=\{(F,H)\in D:F\cap A\in H\}.$$
For finitely many distinct subsets $A$, choose either $B_A$ or its complement. The chosen sets have nonempty intersection. Indeed, choose $F$ to distinguish the traces of each positively chosen $A$ from each negatively chosen $A$; a finite set of witnesses to their differences suffices. Let $H$ consist of the positive traces. Then $(F,H)$ satisfies every choice.

For each family $\mathcal A\subseteq\mathcal P(\mathbb N)$, the sets $B_A$ for $A\in\mathcal A$ and their complements for $A\notin\mathcal A$ therefore extend to an ultrafilter on $D$. Distinct families give distinct ultrafilters. There are $2^{\mathfrak c}$ such families, and a bijection $D\to\mathbb N$ transfers these ultrafilters to $\mathbb N$. $\blacksquare$
