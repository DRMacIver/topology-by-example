---
value: true
status: lean
lean: TopologyByExample.FilterTree.strongFanTightness_familyTree
---
*Claim. Let $M_0,M_1,\dots\subseteq\mathbb N$ be sets that do not belong to $I$. There are $n_i\in M_i$ with $\{n_i:i\in\mathbb N\}\notin I$.* Divide the set of indices into infinite sets $P_0,P_1,\dots$. We choose recursively for $j=0,1,\dots$ the elements $n_i$ with $i\in P_j$ and a set $B_j\in\mathcal A$. Suppose that $B_0,\dots,B_{j-1}$ have been chosen. For each $i\in P_j$ the set $M_i\setminus(B_0\cup\dots\cup B_{j-1})$ is infinite, because $M_i\notin I$. So we can choose pairwise different elements $n_i$ of these sets, $i\in P_j$. Since $\mathcal A$ is maximal, there is a set $B_j\in\mathcal A$ that contains infinitely many of them. It is different from $B_0,\dots,B_{j-1}$. In the end $\{n_i:i\in\mathbb N\}$ has an infinite intersection with each of the infinitely many sets $B_j$. By [(F)](index.md) it does not belong to $I$.

Now let $s\in\overline{A_i}$ for all $i\in\mathbb N$, with $A_i\subseteq T(I)$. If $s\in A_i$ for some $i$, choose $a_i=s$ for this $i$ and the other points arbitrarily. Suppose that $s\notin A_i$ for all $i$. The set $M_i$ of all $n$ for which $A_i\cap\operatorname{cone}(s\frown n)$ is not empty [does not belong to $I$](../summable-filter-tree/index.md). Let $n_i\in M_i$ be as in the claim, and choose $a_i\in A_i\cap\operatorname{cone}(s\frown n_i)$. Then $\{n:\operatorname{cone}(s\frown n)\cap\{a_i:i\in\mathbb N\}\ne\emptyset\}$ is the set $\{n_i:i\in\mathbb N\}\notin I$, so $s\in\overline{\{a_i:i\in\mathbb N\}}$. $\blacksquare$
