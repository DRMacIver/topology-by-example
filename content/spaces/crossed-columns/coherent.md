---
value: true
status: lean
lean: TopologyByExample.CrossedColumns.coherentSpace
---
Let $K,L$ be compact saturated sets and take an open cover of
$K\cap L$. Use the [finite sets of labels](compact.md) $C$ and $E$.
For each $p\in C(K\cap L)\subseteq C(K)$, choose a member of the cover
containing the least point of $K\cap L$ in that column. Its upper
closure in the column remains covered. Let $U$ be the union of the
finitely many chosen open sets.

The sets $K'=K\setminus U$ and $L'=L\setminus U$ are compact.
Moreover $C(K')$ and $C(L')$ are disjoint. Otherwise, choose one point
below the top in each of $K',L'$ in a common column. The higher of these
points belongs to both $K$ and $L$ by [saturation](../../glossary/specialisation-preorder.md),
yet lies outside $U$.

Every point of $K'\cap L'$ is a top. Its label lies in $E(K')\cup E(L')$
or in some $A(p)\cap A(q)$ with $p\in C(K')$ and $q\in C(L')$.
Since $p\ne q$, the latter intersection is contained in
$\{p,q,J(p,q),J(q,p)\}$. Thus only finitely many points remain,
and covering them individually completes a finite subcover.
$\blacksquare$
