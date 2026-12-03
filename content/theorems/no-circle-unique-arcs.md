---
name: Uniqueness of arcs without simple closed curves
kind: general
status: lean
lean: TopologyByExample.NoSimpleClosedCurve.range_eq
references:
- source: nadler-continuum-theory
  locator: 10.6–10.9, pp. 168–170
---
## Statement

A *simple closed curve* in a space $X$ is the image of a continuous injection from the circle into $X$, and an *arc* from $a$ to $b$ is the image of a continuous injection $p : I \to X$ with $p(0) = a$ and $p(1) = b$. In a Hausdorff space containing no simple closed curve, any two arcs with the same endpoints have the same image.

## Proof

Let $p, q : I \to X$ be continuous injections with $p(0) = q(0)$ and $p(1) = q(1)$. Suppose for a contradiction that $p(t) \notin q(I)$ for some $t \in I$. Because $q(I)$ is compact in the Hausdorff space $X$, it is closed, so $C = p^{-1}(q(I))$ is a closed subset of $I$ containing $0$ and $1$ and not containing $t$. Put
$$l = \sup(C \cap [0, t]), \qquad r = \inf(C \cap [t, 1]).$$
Since $C$ is closed and $t \notin C$, we have $l, r \in C$, $l < t < r$, and $p((l, r)) \cap q(I) = \emptyset$.

Because $q$ is injective and $p(l), p(r) \in q(I)$, there are unique $u, v \in I$ with $q(u) = p(l)$ and $q(v) = p(r)$. Since $p$ is injective and $l < r$, we have $p(l) \ne p(r)$ and hence $u \ne v$. Define $P, Q : I \to X$ by
$$P(s) = p((1 - s)l + sr), \qquad Q(s) = q((1 - s)u + sv).$$
Both $P$ and $Q$ are continuous injections with $P(0) = Q(0) = p(l)$ and $P(1) = Q(1) = p(r)$, and their images meet only at these two endpoints because $P((0, 1)) = p((l, r))$ is disjoint from $q(I)$.

The map $h : [0, 2] \to X$ defined by $h(s) = P(s)$ for $s \in [0, 1]$ and $h(s) = Q(2 - s)$ for $s \in [1, 2]$ is continuous, satisfies $h(0) = h(2)$, and is injective on $[0, 2)$. It therefore descends to a continuous injection from the circle (the quotient of $[0, 2]$ identifying $0$ with $2$) into $X$, contradicting the absence of simple closed curves. Hence $p(I) \subseteq q(I)$. Exchanging the roles of $p$ and $q$ gives $q(I) \subseteq p(I)$. $\blacksquare$
