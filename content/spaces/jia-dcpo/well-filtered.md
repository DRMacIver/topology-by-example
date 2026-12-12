---
value: true
status: lean
lean: TopologyByExample.JiaDcpo.wellFilteredSpace
---
Let a closed set $F$ meet every member of a nonempty filtered family
of compact saturated sets. Choose a minimal closed $A\subseteq F$ still
meeting them all. This is possible by Zorn's lemma, since the intersection
of any nonempty chain of such sets meets each member by compactness.
Then $A$ is irreducible. If two proper closed subsets covered $A$, each
would miss a member of the family, and a common refinement would miss $A$.

Fix a member $K$. Its [block indices are bounded](compact.md), say by
$n$. The blocks through $n$ form a closed set. Intersecting $A$ with
this set still meets every member $H$, by considering a member contained
in $K\cap H$. Hence $A$ itself lies in these blocks.

Take a column meeting $A$ in the last block it meets. In this column
$A$ has a greatest point $p$, since unboundedly many levels would force
the top into $A$ by [closedness](scott.md). The column together with all
later blocks is open. By irreducibility every open set meeting $A$ meets
$A$ inside this column, so contains $p$. Thus $A=\overline{\{p\}}$.
Each member of the family meets $A$ and is saturated, so contains $p$.
Their intersection therefore meets $F$. $\blacksquare$
