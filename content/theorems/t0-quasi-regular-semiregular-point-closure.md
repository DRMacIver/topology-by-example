---
name: Isolated points from interiors of point closures
kind: general
concerns: {properties: [t0, quasi-regular, semiregular, has-isolated-point]}
status: lean
lean: TopologyByExample.isOpen_singleton_of_mem_interior_closure
---
## Statement

Suppose that a [$T_0$](../properties/t0.md) space is
[quasi-regular](../properties/quasi-regular.md) or
[semiregular](../properties/semiregular.md). Any point $x$ with
$x\in\operatorname{int}\overline{\{x\}}$ is isolated.

## Proof

Put $V=\operatorname{int}\overline{\{x\}}$. Every open set meeting
$V$ contains $x$. We show that every open neighbourhood $U$ of $x$
contains $V$.

In the quasi-regular case, $U\cap V$ contains the closure of a
nonempty open set $W$. Since $W$ contains $x$, its closure contains
$V$. In the semiregular case choose a regular open neighbourhood
$W$ of $x$ contained in $U$. Then
$V\subseteq\operatorname{int}\overline W=W$.

Thus every point of $V$ has the same open neighbourhoods as $x$.
By $T_0$ we have $V=\{x\}$. $\blacksquare$
