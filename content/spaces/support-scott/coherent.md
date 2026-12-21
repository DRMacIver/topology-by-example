---
value: true
status: lean
lean: instance
---
Let $K,H$ be compact saturated sets and $\mathcal F$ an
[ultrafilter](../../glossary/filter-and-ultrafilter.md) on $X$
containing $K\cap H$. It converges to some $x\in K$ and some $y\in H$.
For every $m$, the set $B_m(x)$ belongs to $\mathcal F$, and each
$t\in B_m(x)$ satisfies $c_m(t)\in A_m(x)$. Apply the
[support limit property](results/support-limits.md) to the image of
$\mathcal F$ under inclusion into the set of all trees. Some $r\in S(x)$
satisfies $c_m(t)=c_m(r)$ on a member of $\mathcal F$ for each $m$.
The same argument at $y$ gives the same $r$, since two members of
an ultrafilter intersect and the observations distinguish trees.

If $r\ne o$, then $r$ is a point, since admissibility passes to all
members of a support by induction. By [specialisation](results/order.md)
and saturation, $r\in K\cap H$. Agreement with $r$ at depth $m+1$
implies membership in $B_m(r)$, so $\mathcal F$ converges to $r$.

If $r=o$, agreement at depth $m+1$ gives $A_m(t)=\{c_m(o)\}$. Hence
$\mathcal F$ converges to every point, in particular to any member of
the nonempty set $K\cap H$. This proves compactness of the intersection
by the ultrafilter criterion. $\blacksquare$
