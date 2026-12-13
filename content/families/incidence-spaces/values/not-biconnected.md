---
property: biconnected
value: false
status: lean
lean: TopologyByExample.FamilyMainClosures.incidence_not_biconnectedSpace
---
Enumerate the countably infinite group $G$ as $(g_n)_{n \in \mathbb{N}}$. Since every block is
infinite and any two distinct blocks meet in a finite set, for each $n$ the set
$B_{g_n} \setminus \bigcup_{k < n} B_{g_k}$ is infinite, so we may choose two distinct points
$a_n, b_n$ in it. Let $A = \{a_n : n \in \mathbb{N}\}$ and $B = X \setminus A$; then
$\{b_n : n \in \mathbb{N}\} \subseteq B$. For any finite set $I \subseteq G$, choosing $N$ above
the indices of all elements of $I$ shows that $a_n$ and $b_n$ lie outside $\bigcup_{i \in I} B_i$
for all $n \ge N$, and the sequences $(a_n)$ and $(b_n)$ are injective. Hence neither $A$ nor $B$
can be covered by finitely many blocks and finitely many points. Because the complement of any two
nonempty open sets has that form, any two open sets meeting $A$ (respectively $B$) intersect inside
$A$ (respectively $B$). Thus $A$ and $B$ partition the space into two disjoint infinite connected
subsets. $\blacksquare$
