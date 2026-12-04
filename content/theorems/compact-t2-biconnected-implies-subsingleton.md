---
name: Compact Hausdorff biconnected spaces have at most one point
kind: implication
hypotheses: [compact, t2, biconnected]
conclusion: subsingleton
status: lean
lean: TopologyByExample.subsingleton_of_compactSpace_of_t2Space_of_biconnectedSpace
---
## Statement

Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
[biconnected](../properties/biconnected.md) space has
[at most one point](../properties/subsingleton.md).

## Proof

Suppose for contradiction that a compact Hausdorff biconnected space $X$ has two
distinct points $x \neq y$. Because $X$ is compact Hausdorff, it is normal, so there
exist open neighbourhoods $U$ of $x$ and $V$ of $y$ whose closures $\overline{U}$
and $\overline{V}$ are disjoint.

In the compact Hausdorff space $X$, the connected component of $x$ in $\overline{U}$
meets the boundary $\overline{U} \setminus U$ (if it stayed inside $U$, it would be
the intersection of the clopen sets of $\overline{U}$ containing $x$, so by
compactness some clopen subset of $\overline{U}$ containing $x$ would lie in $U$ and
hence be a nontrivial clopen subset of $X$, contradicting connectedness). Since
$x \in U$, this component $C_x \subseteq \overline{U}$ is connected and nondegenerate.
By the same argument, the connected component $C_y$ of $y$ in $\overline{V}$ is
connected and nondegenerate. Because $\overline{U} \cap \overline{V} = \varnothing$,
$C_x$ and $C_y$ are disjoint nondegenerate connected subsets of $X$, contradicting
biconnectedness. $\blacksquare$
