---
name: Multiplying a point in a space with a continuous injection into the line obstructs arc connectedness
kind: general
concerns: {properties: [arc-connected, t1]}
status: lean
lean: TopologyByExample.WithOrigins.not_arcConnectedSpace
---
## Statement

Let $X$ be [$T_1$](../properties/t1.md) and let $f:X\to\mathbb R$ be continuous
and injective. Take a disjoint sum of at least two copies of $X$ and identify
the copies of each point except $p\in X$. The quotient is not
[arc connected](../properties/arc-connected.md).

## Proof

Suppose an injective path $q$ joins two different copies of $p$. Project it to
$X$ and then apply $f$, obtaining a real path $g$ with $g(0)=g(1)=f(p)$. If
$g(t)\ne f(p)$ for some $t$, the value halfway between $f(p)$ and $g(t)$ is
attained before and after $t$. That value corresponds to only one point of the
quotient, by injectivity of $f$ and the identification away from $p$. Thus $q$
would visit a point twice.

It follows that $q$ lies entirely among the copies of $p$. These form a discrete
subspace, since each sheet is open and contains just its own copy of $p$. The
connected image of $q$ in this subspace cannot contain both endpoints.
$\blacksquare$
