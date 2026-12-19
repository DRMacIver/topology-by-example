---
name: A neighbourhood basis of compact contractible principal upper sets
kind: general
concerns: {properties: [homogeneous, strongly-locally-homogeneous, r0, c-space, locally-compact, weakly-locally-contractible, has-focal-point]}
status: lean
lean: TopologyByExample.StrongLocalCones.basis
---
## Statement

Let $X$ be [homogeneous](../properties/homogeneous.md) and
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).
Suppose $X$ fails the [$R_0$ axiom](../properties/r0.md). Write $a\le b$
if $a\in\overline{\{b\}}$, and $a<b$ if also $b\not\le a$.

For every point $x$ and neighbourhood $V$ of $x$ there is a $y<x$
in $V$ such that the principal upper set
$$
\uparrow y=\{w\in X:y\le w\}
$$
is a neighbourhood of $x$ contained in $V$. It is
[compact](../properties/compact.md) and [contractible](../properties/contractible.md)
and has $y$ as a [focal point](../properties/has-focal-point.md).

## Proof

Failure of $R_0$ gives points $a<b$. A homeomorphism taking $a$ to $x$
takes $b$ to a point $z$ with $x<z$. Choose an open neighbourhood
$U\subseteq V$ of $x$. The [strict specialisation argument](slh-strict-specialisation.md)
gives $y<x$ in $U$ with $x$ in the interior of $\uparrow y$.

Every open set containing $y$ contains $\uparrow y$, so $\uparrow y$
lies in $U$. In the subspace $\uparrow y$ the only neighbourhood of
$y$ is the whole subspace. Such a space is
[compact](has-focal-point-implies-compact.md) and
[contractible](has-focal-point-implies-contractible.md). $\blacksquare$
