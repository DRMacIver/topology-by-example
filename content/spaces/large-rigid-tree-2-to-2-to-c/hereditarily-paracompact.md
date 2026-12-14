---
value: true
status: lean
lean: instance
---
## Proof

Let $(V_i)_{i \in I}$ be an open cover of a subspace $S$, with $V_i = U_i \cap S$ for open sets $U_i$ of the tree. Assign an index $\iota(x)$ to every list by recursion on its length: the root gets some $i$ with $\varnothing \in U_i$ if there is one, and a child $d :: y$ keeps the index $\iota(y)$ when $d :: y \in U_{\iota(y)}$, and otherwise gets some $i$ with $d :: y \in U_i$ if there is one. Every $x \in S$ lies in some $U_i$, so $x \in U_{\iota(x)}$. The set of lists $x \in U_i$ with $\iota(x) = i$ is open in the tree: such an $x$ has $u_x$-almost all children in $U_i$, and these keep the index $i$. So the sets $T_i = \{x \in S : x \in U_i,\ \iota(x) = i\}$ are open in $S$; they are pairwise disjoint, they cover $S$, and $T_i \subseteq V_i$. A cover by pairwise disjoint open sets is locally finite, so it is a locally finite open refinement. $\blacksquare$
