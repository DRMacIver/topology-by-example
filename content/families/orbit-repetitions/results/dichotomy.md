---
name: 'A category dichotomy'
status: lean
lean: TopologyByExample.OrbitRepetition.dichotomy
order: 18
when: [compact, metrizable]
---
## Statement

Let $X$ be compact metrizable. The space $R(X)$ is Polish if and only
if every orbit of $X$ is open, and Baire if and only if every orbit
of $X$ is open. It is meagre in itself if and only if some orbit of
$X$ is not open.

## Proof

*Open orbits give a Polish space.* The compact metrizable factor is
Polish. The countable product is Polish and so is the
[$G_\delta$ subspace $R(X)$](g-delta.md). Consequently $R(X)$ is
Baire and, being [nonempty](../values/nonempty.md), is not meagre in itself.

*A nonopen orbit forces meagreness.* First each orbit has the Baire
property. With a compatible metric on $X$, the space $C(X,X)$ with
uniform convergence is Polish. The pairs of mutually inverse maps are
closed in its square by continuity of composition on the compact domain.
Evaluation of the first map at a fixed point is continuous, so its range,
the orbit of that point, is analytic and has the Baire property by the
Lusin–Sierpiński theorem.

Suppose no orbit is meagre. For each orbit $Q$ choose an open set
differing from $Q$ by a meagre set. It meets $Q$. Translating by
homeomorphisms gives each $x\in Q$ an open neighbourhood $V_x$ on
which the complement of $Q$ is meagre. If $y\in V_x$, then
$V_x\cap V_y$ is nonempty and open in the Baire space $X$. It therefore
contains a point of both orbits, so $y\in Q$. Hence all orbits are open.

Thus a nonopen orbit implies the existence of a meagre orbit. This makes
[$R(X)$ meagre](../values/meagre.md), so the nonempty space $R(X)$
is neither Baire nor Polish. $\blacksquare$
