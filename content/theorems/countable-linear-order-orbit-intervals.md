---
name: Orbits in countable linear orders with countably many automorphisms
kind: general
concerns:
  properties: [countable-homeomorphism-group, countable]
status: lean
lean: TopologyByExample.CountableChain.finite_orbit_inter_uIcc
---
## Statement

Let $L$ be a countable linear order with countably many automorphisms, and let $a$ and $b$ be
points of one orbit of the automorphism group. Then only finitely many points of that orbit lie
between $a$ and $b$.

## Proof

Call an equivalence relation on $L$ *convex* if its classes are convex, and *invariant* if
automorphisms preserve it.

*Claim 1. Let $\sim$ be convex and invariant, let $x\in L$, and suppose $x\sim g(x)\ne x$ for
some automorphism $g$. Then the orbit of $x$ lies in one class.* Suppose $x\not\sim h(x)$ for
an automorphism $h$. Replacing $h$ by $h^{-1}$ if necessary, assume $x<h(x)$. The points
$h^n(x)$, $n\in\mathbb{N}$, increase and lie in distinct classes. So the orbit of $x$ meets
infinitely many classes. Each class $C$ that it meets contains a point $k(x)$ with $k$ an
automorphism, and $kgk^{-1}$ maps $C$ onto itself and moves $k(x)$. Given any set of such
classes, there is an automorphism that agrees with the chosen map on each class in the set and
is the identity elsewhere. Different sets give different automorphisms, so there are
uncountably many, a contradiction.

*Reduction.* Let $O$ be the orbit of $x$. It suffices to show that finitely many points of $O$
lie between $x$ and each $y\in O$. If $y=x$, the only such point is $x$. Otherwise some
automorphism moves $x$, so $x$ has points of $O$ on both sides. Let $K$ be the set of points of
$L$ with points of $O$ on both sides. It is convex, invariant under automorphisms, and contains
$O$. Every automorphism of $K$ extends by the identity to $L$, so $K$ has countably many
automorphisms. The restrictions of automorphisms of $L$ show that $O$ lies in one orbit of $K$,
and the extensions show that it is a whole orbit of $K$. So we may assume $L=K$. Then no point
of $L$ is an upper or lower bound of $O$.

Write $a\sim b$ if finitely many points of $O$ lie between $a$ and $b$. This relation is convex
and invariant. Suppose that $x\not\sim y$ for some $y\in O$. By Claim 1, no two distinct points
of $O$ are equivalent. In particular, between any two points of $O$ there is another.

*Claim 2. Every orbit $O'$ has a point strictly between any two points $a<b$ of $O$.* Otherwise
take $a',b'\in O$ with $a<a'<b'<b$. Write $u\approx v$ if $u=v$ or no point of $O'$ lies in the
closed interval between $u$ and $v$. This is a convex and invariant equivalence relation with
$a'\approx b'$. By Claim 1, any two points of $O$ are equivalent. But a point of $O'$ has
points of $O$ on both sides, a contradiction.

*Conclusion.* Let $Q$ be the linearly ordered set of classes of $\sim$. It is countable. It has
no greatest element: given $w\in L$, there are $b<b'$ in $O$ with $w<b$, and if $w\sim b'$ then
$b\sim b'$ by convexity, which is false, so the class of $b'$ is greater than that of $w$. In
the same way there is no least element. Automorphisms of $L$ act on $Q$. Colour each class by
its orbit under this action. Each colour occurs strictly between any two classes $p<q$. To see
this, choose $a\in p$ and $b\in q$. Infinitely many points of $O$ lie between them. Hence there
are points $u<u'<v'<v$ of $O$ in $[a,b]$, and by Claim 2 every orbit has a point $z$ with
$u'<z<v'$. The class of $z$ lies strictly between $p$ and $q$, since $u\not\sim u'$ and
$v'\not\sim v$.

List the automorphisms of $L$ as $F_0,F_1,\dots$, with repetitions if necessary. We construct
an automorphism $\varphi$ of the coloured order $Q$ that differs from the action of every
$F_n$. Extend finite order-preserving and colour-preserving partial injections of $Q$ back and
forth. Given a new class, the partial map leaves an open interval in which its image must lie,
and every colour occurs there infinitely often. Thus each class can be added to the domain or
to the range. At stage $n$, add to the domain a class not yet in it, choosing an image other
than its image under $F_n$. The union is the required $\varphi$.

Each class $p$ has the same colour as $\varphi(p)$, so some automorphism of $L$ maps $p$ onto
$\varphi(p)$. Taking such a map on each class gives an automorphism of $L$ that acts on $Q$ as
$\varphi$. It is none of the $F_n$, a contradiction. $\blacksquare$
