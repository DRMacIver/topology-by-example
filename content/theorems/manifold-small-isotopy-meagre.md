---
name: Small isotopies moving meagre sets on compact manifolds
kind: general
concerns: {properties: [compact, locally-n-euclidean, homeomorphism-fixed-point-property, baire]}
status: lean
lean: TopologyByExample.FixedPointIndex.small_isotopy_meagre
---
## Statement

Let $X$ be a [compact](../properties/compact.md) metric space. Suppose
that for some $m\ge 1$ every point is the image of $0$ under an open
embedding $\mathbb R^m\to X$. An *open chart box* is the image under
such an embedding of the open unit ball in the maximum norm.

A subset is *meagre* if it is contained in a countable union of sets
whose closures have empty interior. Let $K\subseteq X$ be meagre.

For every $\varepsilon>0$ there is an isotopy $H_t$ starting at the
identity such that
$$
d(H_t(x),x)<\varepsilon\quad(x\in X,\ 0\le t\le 1),\qquad
H_1(x)\ne x\quad(x\in K).
$$
Each $H_t$ is a homeomorphism, and $H_t(x)$ and $H_t^{-1}(x)$ are
continuous in $(t,x)$. For every $\delta>0$ the fixed set of $H_1$
admits a finite cover by pairwise disjoint open chart boxes of
diameter less than $\delta$.

## Proof

Use the [complete space of isotopies](manifold-generic-coincidences.md)
with uniform convergence of both forward and inverse evaluation.
For each dense open $U\subseteq X$, having every endpoint fixed point
in $U$ is an open condition. We show that it is dense.

Take any nonempty open family of isotopies. By the
[coincidence theorem](manifold-generic-coincidences.md), applied to
the identity map, it contains an isotopy $G_t$ whose endpoint fixed
set admits finite covers by disjoint open chart boxes of arbitrarily
small diameter. Choose one such cover. The part of the fixed set in
each box is compact, since its complement in the fixed set is covered
by the other disjoint open boxes.

Use the [compression into dense open sets](manifold-small-isotopy-nowhere-dense.md)
in each box. Choose its centre in $U$ by changing its parametrisation,
then radially compress its compact piece into $U$. Each change fixes
the complement of the open box. Their composition $\psi$ and its
inverse therefore have displacement bounded by the largest box
diameter. If there are no boxes, take $\psi$ to be the identity.

The endpoint fixed set of $\psi G_t\psi^{-1}$ lies in $U$. This
isotopy belongs to the original open family if the box diameters
were chosen small enough, by uniform continuity of both $G_t(x)$
and $G_t^{-1}(x)$ on $[0,1]\times X$. This proves density.

The complement of $K$ contains a countable intersection of dense
open sets. Apply Baire's theorem to the conditions just proved for
these sets and to the open dense conditions giving the box covers
at scales $1/n$ for positive integers $n$. Their intersection is
dense, so it meets the open ball of radius $\varepsilon$ about the
stationary isotopy. $\blacksquare$
