---
name: Two small shifts towards a finite set of levels
kind: general
concerns: {properties: [locally-n-euclidean, metrizable]}
status: lean
lean: TopologyByExample.FixedPointIndex.StationContacts.stagger
---
## Statement

Write $s$ for the first coordinate on $\mathbb R^3$ with the
maximum norm. Let $K$ be a [compact](../properties/compact.md)
subset of an open set $U$ and let $\varepsilon>0$.

There is a finite $A\subseteq\mathbb R$ such that for every
$\delta>0$ there are homeomorphisms $P,Q$ of $\mathbb R^3$,
supported in a compact part of $U$, moving points by less than
$\varepsilon$ and changing only their first coordinate, with
the following property. Whenever $x,y\in K$ and $s(x)=s(y)$,
at least one of $s(Px),s(Qy)$ lies within $\delta$ of a member
of $A$. Each homeomorphism is given by finitely many affine formulas.

## Proof

The empty case is immediate. Otherwise take $0<d<\varepsilon$
so small that the closed $d$-neighbourhood of $K$ lies in $U$.
Choose a finite $T\subseteq K$ whose open balls of radius $d/2$
cover $K$. Put $A=s(T)$ and
$$
 r(x)=\min\bigl\{\operatorname{dist}(s(x),A),
                   \max(0,d-\operatorname{dist}(x,T))\bigr\}.
$$
The function $r$ is $1$-Lipschitz, vanishes outside the closed
$d$-neighbourhood of $T$ and is given by finitely many affine
formulas, since the maximum norm and distances to finite sets
have this property. On $K$ the first term in the minimum is
less than $d/2$ and the second is greater than $d/2$.

For $0<t<1$ add $t r(x)$ to the first coordinate for $P$ and
subtract it for $Q$. Both maps are homeomorphisms since the
added vector fields have Lipschitz constant less than one.
For a first coordinate $s_0$ common to two points of $K$,
one of $s_0\pm\operatorname{dist}(s_0,A)$ belongs to $A$.
Choosing $t$ with $(1-t)d<\delta$ gives the assertion.
$\blacksquare$
