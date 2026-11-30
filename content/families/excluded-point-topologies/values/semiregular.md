---
property: semiregular
value: true
when: [nontrivial]
status: lean
lean: instance
---
A set is *regular open* if it is the interior of its closure, and a
[semiregular](../../../properties/semiregular.md) space is one whose regular open sets
form a base. We show that the whole space and the singletons $\{x\}$ of ordinary
points are regular open. They form a base, since every open set is either the whole
space or the union of the singletons of its points.

The whole space is regular open, being its own closure and its own interior. Let
$x \in X$. A nonempty closed set contains $p$, so the closure of $\{x\}$ is $\{x, p\}$, the smallest closed set containing
$x$ (it is closed, since it contains $p$). Its interior contains the open set
$\{x\}$. It does not contain $p$: an open set containing $p$ is the whole space,
which is not contained in $\{x, p\}$, since $X$ has a point other than $x$. So
the interior of the closure of $\{x\}$ is a subset of $\{x, p\}$ that contains $x$
but not $p$, that is, $\{x\}$, and $\{x\}$ is regular open. $\blacksquare$

The conclusion fails with a single ordinary point. When $X$ is a single point $x$, the space is the
Sierpiński space $\{x, p\}$, with open sets $\emptyset$, $\{x\}$ and $\{x, p\}$. The
closure of $\{x\}$ is the whole space, so the only regular open sets are $\emptyset$
and the whole space, and the open set $\{x\}$ is not a union of regular open sets: the
space is not semiregular. (With no ordinary point the space is a single point, which
is semiregular.)
