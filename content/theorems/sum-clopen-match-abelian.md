---
name: Commuting homeomorphisms of a sum in terms of its clopen subspaces
kind: general
concerns: {properties: [abelian-homeomorphism-group], operators: [sum]}
status: lean
lean: TopologyByExample.IndependentProjection.abelianHomeomorphismGroup_sum_iff
---
## Statement

The [sum](../operators/sum.md) $Z=X\sqcup Y$ has an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
if and only if the following conditions hold.

* The homeomorphism groups of $X$ and $Y$ are abelian.
* Whenever $U\subseteq X$ and $V\subseteq Y$ are homeomorphic clopen
  subspaces, every self-homeomorphism of $X$ fixes $U$ pointwise and
  every self-homeomorphism of $Y$ fixes $V$ pointwise.

## Proof

Write $H$ for the full homeomorphism group of $Z$ and $K$ for the
subgroup preserving both summands. Restriction identifies $K$ with
the product of the two summand groups.

Suppose $H$ is abelian. Then $K$ and both its factors are abelian.
Each $x\in U$ can be [carried to a point of $V$](sum-clopen-match.md)
by some $h\in H$. A self-homeomorphism of $X$ extended by the identity
on $Y$ fixes $h(x)$, so commutation with $h$ forces it to fix $x$.
Exchange $X$ and $Y$ and use the inverse matching map to obtain the same
conclusion for $V$.

Conversely, by the [clopen neighbourhood criterion](sum-clopen-match.md)
the second condition says that $K$ fixes every point whose $H$-orbit
meets both summands.

First, every $h\in H$ satisfies $h^2\in K$. Otherwise choose $z$ such
that $z$ and $h^2(z)$ lie in opposite summands. Reversing the three
points and replacing $h$ by $h^{-1}$ if necessary, suppose $z$ and
$h(z)$ lie in the same summand $A$. The clopen set
$$
T=A\cap h^{-1}(A)\cap h^{-2}(Z\setminus A)
$$
contains $z$. Both $T$ and $h(T)$ lie in $A$, and they are disjoint
since $h$ takes the former into $A$ and the latter outside $A$.
Exchanging them by $h$ and $h^{-1}$ and fixing the complement gives
an element of $K$ moving $z$. But the $H$-orbit of $z$ contains both $z$
and $h^2(z)$, so $K$ must fix $z$. This is a contradiction.

It follows that $h$ preserves the clopen set of points $w$ for which
$w$ and $h(w)$ lie in the same summand. Keeping $h$ on this set and
using the identity elsewhere defines an element of $K$. In an orbit
meeting both summands, two points lying in the same summand must
therefore coincide, since any map carrying one to the other can be
modified in this way. Such an orbit has just two points, on which
all permutations commute.

On orbits contained in a single summand, each $h$ agrees with its
modification in $K$. These modifications commute by the first condition.
Thus the action commutes on every orbit. $\blacksquare$
