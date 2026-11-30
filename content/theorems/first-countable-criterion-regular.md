---
name: A regular space whose point closures are $G_\delta$ sets and whose points have countably compact neighbourhoods is first countable
kind: general
status: lean
lean: TopologyByExample.firstCountableTopology_of_regularSpace_of_isGδ_closure
concerns:
  properties: [regular, first-countable, perfectly-normal]
---
## Statement

A set $K \subseteq X$ is *countably compact* if every sequence of points of $K$
has a cluster point in $K$: a point $a \in K$ such that every neighbourhood of
$a$ contains the $n$-th term for infinitely many $n$. Let $X$ be a
[regular](../properties/regular.md) space such that, for every $x \in X$, the
closure $\overline{\{x\}}$ is the intersection of countably many open sets and
$x$ has a countably compact neighbourhood. Then $X$ is
[first countable](../properties/first-countable.md).

## Proof

Fix $x \in X$. Write $\overline{\{x\}} = \bigcap_n U_n$ with each $U_n$ open, and
let $K$ be a countably compact neighbourhood of $x$. Each $U_n$ is an open set
containing $x$, so by the [equivalent form of regularity](../properties/regular.md) it contains a
closed neighbourhood $V_n$ of $x$. Put $W_n = K \cap V_0 \cap \dots \cap V_n$, a neighbourhood of $x$. We show
that the $W_n$ form a neighbourhood base at $x$.

Suppose not: some open set $O \ni x$ contains no $W_n$. Choose
$y_n \in W_n \setminus O$ for each $n$. The $y_n$ lie in $K$, so they have a
cluster point $a \in K$.

*$a \in V_i$ for every $i$.* Otherwise $X \setminus V_i$ is an open
neighbourhood of $a$, so it contains $y_n$ for infinitely many $n$; but
$y_n \in V_i$ for every $n \ge i$.

So $a \in \bigcap_i V_i \subseteq \bigcap_i U_i = \overline{\{x\}}$. Since
[regular spaces are R₀](regular-implies-r0.md), the open set $O$, which contains
$x$, contains $\overline{\{x\}}$ (the
[equivalent form of the R₀ property](../properties/r0.md)), so $a \in O$. Then $O$
is a neighbourhood of the cluster point $a$, so it contains some $y_n$,
contradicting the choice of $y_n$. $\blacksquare$
