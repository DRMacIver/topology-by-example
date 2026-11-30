---
property: semiregular
value: true
when: [nontrivial]
status: lean
lean: instance
---
We show that the whole space and the singletons $\{x\}$ of ordinary points are
regular open. They form a base, since every open set is either the whole space
or the union of the singletons of its points.

The whole space is regular open. Let $x \in X$. A nonempty closed set contains
$p$, so the closure of $\{x\}$ is $\{x, p\}$, the smallest closed set containing
$x$ (it is closed, since it contains $p$). Its interior contains the open set
$\{x\}$. It does not contain $p$: an open set containing $p$ is the whole space,
which is not contained in $\{x, p\}$, since $X$ has a point other than $x$. So
the interior of the closure of $\{x\}$ is $\{x\}$, and $\{x\}$ is regular open.
$\blacksquare$

Two ordinary points are needed: when $X$ has a single point $x$, the closure of
$\{x\}$ is the whole space, the only regular open sets are $\emptyset$ and the
whole space, and the space, the Sierpiński space, is not semiregular.
