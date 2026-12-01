---
name: Infinite closed subsets of βℕ contain βℕ
kind: general
status: lean
lean: TopologyByExample.StoneCechNaturals.exists_closedEmbedding_of_infinite_isClosed
references:
- source: gillman-jerison
  locator: Problem 6O.6
concerns:
  spaces: [stone-cech-naturals, stone-cech-remainder]
---
## Statement

Every infinite closed subset $K$ of $\beta\mathbb N$ contains a closed subspace homeomorphic to $\beta\mathbb N$.

## Proof

An infinite Hausdorff space contains [a sequence of pairwise disjoint infinite open sets](infinite-hausdorff-disjoint-open-sequence.md). Choose such sets $U_n$ in $K$ and points $p_n\in U_n$. Refine each $U_n$ at $p_n$ to the trace of a basic clopen set $\widehat A_n=\{u:A_n\in u\}$ of $\beta\mathbb N$. Thus $A_n\in p_n$, while $A_m\notin p_n$ whenever $m\ne n$.

Put $B_n=A_n\setminus\bigcup_{i<n}A_i$. Each $B_n$ still belongs to $p_n$, since an ultrafilter omitting finitely many sets omits their union. The sets $B_n$ are pairwise disjoint. Define $q:\mathbb N\to\mathbb N$ by $q(k)=n$ on $B_n$, assigning value zero outside their union. The map on ultrafilters induced by $q$ is continuous and sends $p_n$ to the principal ultrafilter at $n$.

Since $K$ is compact Hausdorff, the map $n\mapsto p_n$ extends continuously to $g:\beta\mathbb N\to K$. Composing $g$ with the inclusion into $\beta\mathbb N$ and the map induced by $q$ gives the identity on the principal ultrafilters. Both maps are continuous, so equality on that dense set gives equality everywhere. Hence $g$ is injective. Compactness of its domain and Hausdorffness of $K$ make it a closed embedding. $\blacksquare$
