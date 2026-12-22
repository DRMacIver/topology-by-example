---
name: Countable linear orders with a point of trivial stabiliser
kind: general
concerns:
  properties: [nontrivial-point-stabilizers, finitely-many-orbits]
status: lean
lean: TopologyByExample.CountableChain.finite_or_exists_int
---
## Statement

Let $L$ be a countable linear order whose automorphism group has finitely many orbits. Suppose
that some point $z$ of $L$ is fixed by no automorphism other than the identity. Then $L$ is
finite, or some convex subset of $L$ is isomorphic to $\mathbb{Z}$ and has finite complement.

## Proof

An automorphism is determined by the image of $z$, so there are countably many. If every
automorphism fixes $z$, the identity is the only automorphism, every orbit is a point, and $L$
is finite.

Otherwise let $O$ be the orbit of $z$ and let $H$ be the set of points $y$ with $a\le y\le b$
for some $a,b\in O$. The set $H$ is convex and invariant under automorphisms. It has no
greatest or least element: if $g(z)>z$ and $y\le k(z)$, then $y<k(g(z))$, and similarly with
$g^{-1}$ on the other side.

*The complement of $H$ is finite.* Let $k$ be an automorphism. The map equal to $k$ on $H$ and
to the identity elsewhere is an automorphism that agrees with $k$ at $z$, so it is $k$. Hence
$k$ fixes every point outside $H$. Each of these points is an orbit, so there are finitely
many.

*Intervals in $H$ are finite.* It is enough to consider $[a,b]$ with $a,b\in O$. Choose an
automorphism $k$ with $k(a)=b$. Let $O'$ be an orbit with a point $c$ in $[a,b]$. Then
$k^{-1}(c)\le a$ and $b\le k(c)$, so $O'\cap[a,b]$ lies between two points of $O'$. It is
finite, since [finitely many points of an orbit lie between any two of its
points](countable-linear-order-orbit-intervals.md). There are finitely many orbits, so $[a,b]$
is finite.

A nonempty linear order without endpoints in which all intervals $[a,b]$ are finite is
isomorphic to $\mathbb{Z}$. $\blacksquare$
