---
name: '$G_\delta$ points from interiors of point closures in σ-discrete spaces'
kind: general
concerns: {properties: [sigma-discrete, t0, gdelta-points]}
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.isGδ_singleton_of_mem_interior_closure
---
## Statement

In a [σ-discrete](../properties/sigma-discrete.md)
[$T_0$](../properties/t0.md) space, any point $x$ with
$x\in\operatorname{int}\overline{\{x\}}$ is a
[$G_\delta$ point](../properties/gdelta-points.md).

## Proof

Let $D$ be a discrete subset missing $x$. If $x\in\overline D$,
choose $y\in D\cap\operatorname{int}\overline{\{x\}}$ and an
open set $W$ with $W\cap D=\{y\}$. Since $y\in\overline{\{x\}}$,
we have $x\in W$. Thus
$x\in W\cap\overline D\subseteq\overline{W\cap D}=\overline{\{y\}}$.
This makes $x$ and $y$ indistinguishable, contrary to $T_0$.

Delete $x$ from each member of a countable cover by discrete sets.
The closures of the resulting sets all miss $x$ and cover the
remaining points. Their open complements have intersection $\{x\}$.
$\blacksquare$
