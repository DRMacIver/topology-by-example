---
name: The two orderings of an infinite T₀ Toronto space failing T₁
kind: general
concerns:
  properties: [toronto, t0, t1, finite, hereditarily-connected, alexandrov]
status: lean
lean: TopologyByExample.TorontoOrder.toronto_iff
---
## Statement

Let $X$ be an infinite [T₀](../properties/t0.md) space failing
[T₁](../properties/t1.md). Write $\kappa$ for its cardinality, viewed as
the least ordinal of that cardinality. Then $X$ is
[Toronto](../properties/toronto.md) if and only if it is homeomorphic to
$\kappa$ with either all upper sets or all lower sets as its open sets.

A subset of a linear order is an *upper set* if it contains every point
above each of its members. A *lower set* is defined dually.

## Proof

Suppose $X$ is Toronto. Write $x\preceq y$ when
$x\in\overline{\{y\}}$. This is a linear order by T₀ and
[hereditary connectedness](toronto-not-t1-not-finite-implies-hereditarily-connected.md).
It restricts to subspaces and is preserved by homeomorphisms. Thus every
subset of size $\kappa$ is order-isomorphic to $X$, also if we reverse
the order.

For any $x$, at least one of $\{y:y\preceq x\}$ and $\{y:x\preceq y\}$ has size
$\kappa$, since together they cover $X$. Orient the order, writing it as
$\le$, so that some final segment $[x,\infty)$ has size $\kappa$. This
segment has a least point, so $X$ and every subset of size $\kappa$ have
least points.

Let $S$ be the set of points $a$ for which $[a,\infty)$ has size
$\kappa$. If $|S|<\kappa$, the complement has size $\kappa$ and hence
a least point $b$. But $[b,\infty)$ then contains the complement, giving
$b\in S$. Thus $|S|=\kappa$. For a nonempty $A\subseteq S$ take $a\in A$.
The set $A\cup[a,\infty)$ has size $\kappa$ and its least point belongs
to $A$. This well-orders $S$, and hence also $X$.

Every strictly increasing self-map $f$ of a well-order satisfies
$x\le f(x)$ for all $x$. Otherwise the least $x$ with $f(x)<x$ would
satisfy $f(f(x))<f(x)$ as well. Consequently no proper initial segment
of $X$ can have size $\kappa$, for an order-isomorphism onto one would
move its first omitted point downwards. Thus the order type is $\kappa$.

In this order every point $a$ has a successor $a+1$. If $\le$ agrees
with $\preceq$, every open set is an upper set and
$[a+1,\infty)=X\setminus\overline{\{a\}}$ is open. The set of
successors has size $\kappa$. On this subspace every principal upper
set is therefore open, so every upper set is open. A homeomorphism
onto this subspace preserves the order, giving the same conclusion on
$X$. If $\le$ reverses $\preceq$, every open set is a lower set and
$[0,a]=X\setminus\overline{\{a+1\}}$ is open. Hence all lower sets
are open.

Conversely, a subset of $\kappa$ of size $\kappa$ has order type at
most $\kappa$ as a suborder, and at least $\kappa$ by cardinality.
The upper set topology restricts to the upper set topology of the
suborder, since each principal upper set there is the trace of one
in $\kappa$. The same holds for lower sets. In either case the
order-isomorphism is a homeomorphism. $\blacksquare$
