---
name: GO-spaces are shrinking
kind: implication
hypotheses: [go-space]
conclusion: shrinking
status: lean
lean: TopologyByExample.OrderedShrinking.shrinking
---
## Statement

Every [GO-space](../properties/go-space.md) is
[shrinking](../properties/shrinking.md).

## Proof

Fix a compatible order on $X$ and an open cover $\mathcal U$.
The space is [monotonically normal](go-space-implies-monotonically-normal.md)
and hence normal. It suffices to assign each $U\in\mathcal U$ a closed
subset $F_U$ so that these sets cover $X$. Normality then gives open
$W_U\supseteq F_U$ with $\overline{W_U}\subseteq U$.
Also, on any closed set covered by finitely many members of $\mathcal U$
we can make such a closed assignment by the finite shrinking lemma.

For each $x$ choose a convex neighbourhood $V_x$ inside some cover member.
Put two points in the same class if the closed interval between them
has a finite cover by the $V_x$. This is an equivalence relation, since
the interval between two points lies in the union of the intervals from
them to any third point. Each class is open since it contains $V_x$
whenever it contains $x$. Thus the classes are also closed. We can make
the assignments separately on the classes, intersect them with the
respective classes and take unions, which remain closed because the
classes form an open partition.

Fix a point $p$ in one class and consider its upper half
$T=\{y\text{ in the class}:y\ge p\}$. It is closed since rays of the
form $[p,\infty)$ are closed in a GO-space. For every $y\in T$ the
interval $[p,y]$ has a finite cover by the $V_x$.

Suppose first that some $c\in T$ has the property that for every
$y\in T$ with $y\ge c$, a single cover member contains $[c,y]$.
Use the finite shrinking lemma on $[p,c]$ and the
[initial interval argument](closed-shrinking-initial-intervals.md)
on $T\cap[c,\infty)$. Unite the two closed sets assigned to each $U$.

Otherwise, starting at $x_0=p$, choose successively $x_{n+1}\in T$
above $x_n$ such that no member of $\mathcal U$ contains
$[x_n,x_{n+1}]$. This sequence eventually exceeds every $y\in T$.
Indeed, if it were bounded by $y$, some $V_x$ in a finite cover of
$[p,y]$ would contain two sequence terms. By convexity it would
contain a whole interval $[x_n,x_{n+1}]$, a contradiction.

The closed sets $T\cap[x_n,x_{n+1}]$ therefore cover $T$ and are
locally finite. A point of $T$ lies in an open ray $(-\infty,x_n)$
meeting only finitely many of them, and points outside $T$ have a
neighbourhood missing them all. Each set has a finite subcover.
Shrink separately on these sets, intersect the resulting closed sets
with the sets they cover, and unite the contributions to each $U$.
Local finiteness makes the unions closed.

Reversing the order gives an assignment for the lower half as well.
Uniting the two assignments finishes the class and hence the proof.
$\blacksquare$
