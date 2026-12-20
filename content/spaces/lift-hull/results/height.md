---
name: Heights of descendants
order: 1
status: lean
lean: TopologyByExample.LiftHull.Gen.lt_height_of_mem_desc
---
## Statement

Every descendant of a generator $A$ has height strictly greater
than its level $t_A$.

## Proof

Let $x\in D(A)$ and argue by induction on the tree. Suppose that
$h(x)\le t_A$. On a member of the root ultrafilter the children lie
in $H(A)$ and have heights below some $c<h(x)$. By the induction
hypothesis none of these children can lie in $D(A)$. Hence they
belong to $A$. There are only finitely many points of $A$ below
$c<t_A$. This contradicts injectivity of the sequence of children
and freeness of the ultrafilter. $\blacksquare$
