---
name: 'A countable base from a dense set and clopen rays'
kind: implication
hypotheses: [go-space, separable, countably-many-clopen-sets]
conclusion: second-countable
status: lean
lean: TopologyByExample.GeneralizedOrderedSpace.secondCountable_of_countablyManyClopenSets
---
## Statement

A [separable](../properties/separable.md)
[generalized ordered space](../properties/go-space.md) with
[countably many clopen sets](../properties/countably-many-clopen-sets.md)
is [second countable](../properties/second-countable.md).

## Proof

Fix a compatible order and a countable dense set $D$. Form a countable
family from all clopen sets and all open rays with endpoint in $D$.
We show that intersections of two members give a base. All
strict rays are open. Indeed, at any point of such a ray, a convex
neighbourhood avoiding the endpoint lies entirely in the ray.

Let $V$ be a convex neighbourhood of $x$. If its interior contains
a point below $x$, then it contains such a point $d\in D$, by openness
of $(-\infty,x)$. Take $L=(d,\infty)$. Otherwise take $L=[x,\infty)$.
In this case $L$ is open, being the union of $\operatorname{int} V$
and $(x,\infty)$, and its complement is open too.

In either case $L$ belongs to the family, contains $x$ and has
$L\cap(-\infty,x]\subseteq V$ by convexity. The reverse order
gives a member $R$ containing $x$ with $R\cap[x,\infty)\subseteq V$.
Thus $x\in L\cap R\subseteq V$, as required. $\blacksquare$
