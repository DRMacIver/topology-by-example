---
name: Common descendants and primitive points
order: 3
status: lean
lean: TopologyByExample.LiftHull.desc_inter_subset
---
## Statement

For arbitrary sets $A,B$ of trees, if $B\cap D(A)$ is finite then
$$
 D(A)\cap D(B)\subseteq D(A\cap H(B)).
$$
In particular the conclusion holds for generators in the chosen
family when $B$ has priority at most that of $A$.

## Proof

*Hull operations.* Induction on the tree gives monotonicity and
idempotence of $H$. Indeed if $S\subseteq H(T)$, a lift of children
in $H(S)$ is a lift of children in $H(T)$, by induction on the
children. The same argument gives $D(S)\subseteq D(T)$. Both $H$
and $D$ preserve binary unions because an ultrafilter containing a
union contains one of the two sets. Finite sets have no descendants.
Otherwise induction would force the children of a descendant, on
a member of a free ultrafilter, to belong to that finite set.

*Intersections.* For any $A,B$, let
$$
 S=(A\cap H(B))\cup(B\cap H(A)).
$$
Then $H(A)\cap H(B)\subseteq H(S)$. This holds directly for points
in $A$ or $B$. For a common descendant the children lie in both hulls
on a member of the root ultrafilter, so induction applies. In the
second term defining $S$ one may replace $H(A)$ by $D(A)$ since
$A\cap B\subseteq A\cap H(B)$. Thus a common descendant lies in
$D(A\cap H(B))\cup D(B\cap D(A))$. The second set is empty by the
finiteness hypothesis. $\blacksquare$
