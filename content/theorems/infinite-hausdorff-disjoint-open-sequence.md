---
name: Disjoint infinite open sets in an infinite Hausdorff space
kind: general
status: lean
lean: exists_seq_infinite_isOpen_pairwise_disjoint
concerns:
  properties: [t2]
---
## Statement

Every infinite Hausdorff space contains a sequence of pairwise disjoint infinite open subsets.

## Proof

First construct pairwise disjoint nonempty open sets $V_n$. If the space is discrete, choose distinct points and take their singletons. Otherwise, fix a nonisolated point $x$. Suppose finitely many $V_i$ have been chosen with $x\notin\overline{V_i}$. The complements of their closures have intersection an open neighbourhood $W$ of $x$. Choose $y\in W\setminus\{x\}$ and disjoint open neighbourhoods $P$ of $y$ and $Q$ of $x$. The set $V_n=P\cap W$ is nonempty and open, misses all previous $V_i$, and its closure misses $x$ because it is disjoint from the open neighbourhood $Q$. This continues the induction.

Partition the indices into countably many disjoint infinite sets $I_n$ and put $U_n=\bigcup_{i\in I_n}V_i$. These sets are open and pairwise disjoint. Each contains infinitely many nonempty disjoint subsets, so is infinite. $\blacksquare$
