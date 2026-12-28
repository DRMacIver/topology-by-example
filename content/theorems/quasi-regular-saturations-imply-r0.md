---
name: Symmetry of specialization from quasi-regularity and singleton saturations
kind: general
concerns: {properties: [quasi-regular, r0, almost-p-space]}
status: lean
lean: TopologyByExample.QuasiRegularSpace.r0_of_saturations
---
## Statement

Suppose that in a [quasi-regular](../properties/quasi-regular.md)
space the intersection $S(x)$ of all open neighbourhoods of each
point $x$ has nonempty interior. Then the space is
[$R_0$](../properties/r0.md).

## Proof

Choose a nonempty open set $V$ with $\overline V$ contained in
the interior of $S(x)$. Since $V\subseteq S(x)$, every neighbourhood
of $x$ meets $V$. Thus
$$
 \overline{\{x\}}\subseteq\overline V\subseteq S(x).
$$
This says that whenever $y\in\overline{\{x\}}$, every neighbourhood
of $x$ contains $y$, so $x\in\overline{\{y\}}$. $\blacksquare$
