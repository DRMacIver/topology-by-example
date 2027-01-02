---
name: 'Homeomorphisms are the elements of the group'
order: 1
status: lean
lean: TopologyByExample.ContactRigid.MarkedContact.realises
---
## Statement

For each $g\in G$ the map $x\mapsto gx$ is continuous, and every
homeomorphism $e$ of the space has the form $e(x)=gx$ for some $g\in G$.

## Proof

We check the assumptions of the theorem on
[realising a group by a marked ultrafilter](../../../theorems/realising-group-actions-by-marked-ultrafilters.md),
with equality as the relation $R$ and with $z=x_0$. Topological terms refer to
the coarse topology. It is [Hausdorff](../values/hausdorff.md), since $c$ is
separating, so both separation assumptions hold. The properties required of
$p$ alone are those of a
[marked ultrafilter](../../../theorems/rich-colouring-marked-ultrafilter.md).
The set $F$ contains $p$ and is preserved by $G$, and its members are free.

*The set $S$ near $x_0$.* If $q$ is a free ultrafilter containing $S$, then it
contains every set containing all but finitely many points of $S$. A
neighbourhood of $x_0$ contains a set given by conditions $t(gx)=t(gx_0)$ for
finitely many $g\in G$, so it contains $y_n$ for all large $n$. Likewise, for
each $g\in G$ we have $m(gy_n)=0$ for all large $n$. Hence $q$ converges to
$x_0$ and contains $\{x:m(gx)=0\}$ for every $g\in G$.

*Limits and marks.* So $g_*q$ converges to $gx_0$ for each $g_*q\in F$. Each
member of $F$ other than $p$ contains $\{m=0\}$. For $g_*p$ with $g\ne1$ this
holds by the choice of $p$, and for the others it was just shown.

*Members of $F$ isolated by a set.* Let $r\in F$, and suppose $B\in r$ belongs
to no other member of $F$. We show that $r=g_*p$ for some $g\in G$.
Otherwise $r=g_*q$ with $q$ free and $S\in q$. The set $S\cap g^{-1}B$ belongs
to $q$, so it is infinite. Of two disjoint infinite subsets of it, one, say
$S'$, is not in $q$. Let $q'$ be a free ultrafilter containing $S'$. Then
$g_*q'\in F$ contains $B$, so $g_*q'=g_*q$ and $q'=q$. This contradicts
$S'\notin q$. $\blacksquare$
