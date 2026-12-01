---
name: Cones avoiding a locally avoidable relation
status: lean
lean: TopologyByExample.RudinDowker.exists_pair_free_cone
references:
- source: rudin-1971-dowker
  locator: §III, Lemmas 5–6, pp. 182–184
---
## Statement

Let $t$ be a bounded ordinal function with every $\operatorname{cf}(t(n))>\aleph_0$. Let $P$ be a relation on pairs of points of Rudin’s space $X$. Suppose each point has an open neighbourhood $U$ for which no pair in $U\times U$ satisfies $P$.

There is $a<t$ coordinatewise such that no pair of points in $X\cap(a,t]$ satisfies $P$.

## Proof

First restrict both points of the pair to coordinate cofinalities at most a fixed finite aleph $\kappa>\aleph_0$. If every strict cone below $t$ contained such a pair, recursively choose pairs along a chain of length $\kappa$. At coordinates with cofinality exceeding $\kappa$, require both new entries to exceed all earlier entries. At coordinates with cofinality at most $\kappa$, use cofinal sequences in $t(n)$ and make the finitely many cofinality classes recur along the chain. This is the [paired-chain construction](collectionwise-normality.md).

Its coordinatewise limit is $t(n)$ at the latter coordinates and the supremum of the chain at the former. Each coordinate has uncountable cofinality at most $\kappa$, so the limit belongs to $X$. Every neighbourhood of the limit contains both points of one of the chosen pairs, contradicting local avoidance of $P$. Thus a cone avoiding all pairs with this fixed cofinality bound exists.

Carry this out for every finite aleph bound, and take the coordinatewise supremum of the resulting lower bounds. It is still strictly below $t$, since each $t(n)$ has uncountable cofinality. Every pair of points of $X$ has some common finite aleph bound on its coordinate cofinalities, so the resulting cone avoids every pair satisfying $P$. $\blacksquare$
