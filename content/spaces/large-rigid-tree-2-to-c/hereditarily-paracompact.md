---
value: true
status: lean
lean: instance
---
## Proof

Let $(V_i)_{i \in I}$ be an open cover of a subspace $S$, with $V_i = U_i \cap S$ for open sets $U_i$ of the tree. Assign an index $\iota(x)$ to every list by recursion on its length: the root gets some $i$ with $\emptyset \in U_i$ if there is one, and a child $d :: y$ keeps the index $\iota(y)$ when $d :: y \in U_{\iota(y)}$, and otherwise gets some $i$ with $d :: y \in U_i$ if there is one. The sets $T_i = \{x \in S : x \in U_i,\ \iota(x) = i\}$ are open, pairwise disjoint and cover $S$, and $T_i \subseteq V_i$. A disjoint open refinement is locally finite. $\blacksquare$
