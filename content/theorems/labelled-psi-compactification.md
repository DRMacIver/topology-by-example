---
name: 'Compactified Ψ-spaces with Cantor labels'
kind: general
concerns:
  properties: [alpha-3, compact, t2, separable, hereditarily-realcompact, finite-cantor-bendixson-rank, strongly-frechet-urysohn, submetrizable]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.Alpha.Labelled.profile
---
## Statement

Let $D$ be countably infinite and let $\ell:D\to 2^{\mathbb N}$.
For each $x\in 2^{\mathbb N}$ choose an infinite $A_x\subseteq D$
on which the labels $\ell$ converge to $x$. This means that for every
neighbourhood $U$ of $x$, the set $A_x\setminus\ell^{-1}(U)$ is finite.

The $A_x$ are almost disjoint. The
[one-point compactification](../operators/one-point-compactification.md)
$K$ of their [Ψ-space](../families/psi-spaces/index.md) is compact
Hausdorff, separable, [hereditarily realcompact](../properties/hereditarily-realcompact.md),
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md)
and has [$\alpha_3$](../properties/alpha-3.md). Its third
[Cantor–Bendixson derivative](../glossary/cantor-bendixson-derivative.md)
is empty.

## Proof

An infinite intersection of $A_x$ and $A_y$ would have labels
converging to both $x$ and $y$ in a Hausdorff space, forcing $x=y$.
Call the point added along $A_x$ the tip $p_x$.

Extend $\ell$ to the Ψ-space $P$ by $p_x\mapsto x$. This extension
is continuous by convergence on $A_x$. To distinguish isolated points
as well, add a second Cantor coordinate, taking value $0$ on the tips
and the characteristic function of $\{d\}$ at $d\in D$. Its coordinates
are continuous since each isolated singleton is clopen. We have a
continuous injection of $P$ into the square of Cantor space.

The Ψ-space is [locally compact](../families/psi-spaces/values/compact-open-basis.md),
[Hausdorff](../families/psi-spaces/values/t2.md) and
[separable](../families/psi-spaces/values/separable.md), so $K$ is compact
Hausdorff and [separable](one-point-compactification-separable.md).
The injection shows that $P$ is [submetrizable](../properties/submetrizable.md).
Since $P$ is completely regular of size $\mathfrak c$, it is
[hereditarily realcompact](submetrizable-completely-regular-cardinality-at-most-2-to-c-implies-hereditarily-realcompact.md).
This property [passes to $K$](one-point-compactification-hereditarily-realcompact.md).
Submetrizability also gives [$\alpha_3$ at infinity](one-point-submetrizable-alpha-3.md).
Finally $P$ is first countable and the injection has compact fibres,
so [strong Fréchet selection holds in $K$](one-point-compactification-strongly-frechet-compact-fibres.md).

The first derivative omits $D$. Each tip is isolated among the
remaining points. Only $\infty$ can remain after a second derivative,
and the third is empty. $\blacksquare$
