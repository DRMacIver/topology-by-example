---
name: 'A cluster point criterion for sequential continuity of division'
kind: general
concerns:
  properties: [baire, t2, admits-topological-group-structure]
status: lean
lean: TopologyByExample.Alpha.SemitopologicalGroups.seqDivision_of_clusters
---
## Statement

In a [Baire](../properties/baire.md) [Hausdorff](../properties/t2.md)
group with separately continuous multiplication, suppose that
$(a_n b_n^{-1})$ has a cluster point whenever $a_n,b_n\to 1$.
Then division is sequentially continuous, so that
$a_n b_n^{-1}\to xy^{-1}$ whenever $a_n\to x$ and $b_n\to y$.

## Proof

First take $x=y=1$. If the quotients fail to converge to $1$,
a subsequence stays outside a fixed neighbourhood of $1$.
The corresponding subsequences of $(a_n)$ and $(b_n)$ still converge
to $1$, so the quotients along this subsequence have a cluster point.
The [Baire argument](baire-quotient-clusters.md) makes it $1$,
a contradiction.

In general $x^{-1}a_n$ and $y^{-1}b_n$ converge to $1$. Their quotient
is $x^{-1}a_n b_n^{-1}y$. Apply the first case and translate back.
$\blacksquare$
