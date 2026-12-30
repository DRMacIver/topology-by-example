---
name: Reducing shrinking to a closed subspace with a point-countable cover
kind: general
concerns: {properties: [shrinking, countable-tightness, normal-hausdorff]}
status: lean
lean: TopologyByExample.ChartShrinking.reduction
---
## Statement

Let $X$ be [normal Hausdorff](../properties/normal-hausdorff.md) with
[countable tightness](../properties/countable-tightness.md), and suppose
$X$ is covered by at most $\aleph_1$ compact sets. For any open cover
$\mathcal U$ put
$$
Z=\{x\in X:\{U\in\mathcal U:x\in U\}\text{ is countable}\}.
$$
Then $Z$ is closed and $\mathcal U$ admits a
[shrinking](../properties/shrinking.md) if and only if the family
$(U\cap Z)_{U\in\mathcal U}$, indexed by $\mathcal U$, does in $Z$.

## Proof

For $x\in\overline Z$ choose countable $C\subseteq Z$ with
$x\in\overline C$. Every $U\in\mathcal U$ containing $x$ contains some
point of $C$. Thus $x$ belongs to only countably many members and $x\in Z$.

A shrinking restricts to a shrinking. Conversely, take the closures
in $Z$ of the members of a shrinking on $Z$. They are closed in $X$.
By normality expand each into an open set $V_U$ with
$\overline{V_U}\subseteq U$. The closed set
$D=X\setminus\bigcup_{U\in\mathcal U}V_U$ misses $Z$.

Intersect the compact sets in the hypothesis with $D$ to cover it by
compact sets $K_\alpha$, $\alpha<\omega_1$, allowing empty sets.
At stage $\alpha$ remove from consideration the members of $\mathcal U$
used at earlier stages. Only countably many have been used, so the
remaining members still cover $K_\alpha$. By regularity each point of
$K_\alpha$ has an open neighbourhood whose closure lies inside one
of these remaining members. Keep finitely many neighbourhoods covering
$K_\alpha$ and mark the corresponding members as used.

For each $U$ adjoin to $V_U$ the neighbourhoods assigned to it. They
come from at most one stage, so there are only finitely many. The closure
of the resulting open set still lies in $U$, and these sets cover $X$. $\blacksquare$
