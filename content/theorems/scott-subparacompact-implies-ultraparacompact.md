---
name: Subparacompact Scott spaces are ultraparacompact
kind: implication
hypotheses: [scott, subparacompact]
conclusion: ultraparacompact
status: lean
lean: TopologyByExample.ScottTopologySpace.ultra_of_subpara
---
## Statement

Every [subparacompact](../properties/subparacompact.md) space with the
[Scott topology](../properties/scott.md) is
[ultraparacompact](../properties/ultraparacompact.md).

## Proof

Write $y\le x$ when $y\in\overline{\{x\}}$. In any subparacompact
space, every open cover has a member containing $\downarrow x$.
Indeed, take an open refinement in which exactly one set contains
$x$. Every set of the refinement meeting $\downarrow x$ contains $x$,
so this one set covers $\downarrow x$.

Consequently the family of all open sets missing at least one point
of $\downarrow x$ cannot cover the space. For a point $m$ outside
their union, every open neighbourhood of $m$ contains $\downarrow x$.
Thus $m\le y$ for all $y\le x$, including $x$ itself.

If $z\le x$, then $m$ is also least in $\downarrow z$. Least points
of the same lower set have the same upper set. Hence the sets
$\uparrow m$ obtained in this way partition the space, and comparable
points lie in the same part. Each part is Scott open, since it is
upward closed and any nonempty directed set with supremum in the
part lies entirely in it.

Finally, every open set containing $m$ contains $\uparrow m$, so the
partition refines every open cover. $\blacksquare$
