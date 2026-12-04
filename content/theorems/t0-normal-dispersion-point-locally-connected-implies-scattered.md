---
name: T₀ normal locally connected spaces with a dispersion point are scattered
kind: implication
hypotheses: [t0, normal, has-dispersion-point, locally-connected]
conclusion: scattered
status: lean
lean: TopologyByExample.scatteredSpace_of_t0_normal_hasDispersionPoint_locallyConnected
---
## Statement

Every [T₀](../properties/t0.md), [normal](../properties/normal.md),
[locally connected](../properties/locally-connected.md) space that
[has a dispersion point](../properties/has-dispersion-point.md) is
[scattered](../properties/scattered.md).

## Proof

Let $X$ be a T₀, normal, locally connected space with a dispersion point $p \in X$. As established
in the proof of [complete normality](t0-normal-dispersion-point-locally-connected-implies-completely-normal.md),
$\overline{\{p\}} \setminus \{p\}$ has at most one point, and every singleton $\{x\}$ with
$x \notin \overline{\{p\}}$ is open in $X$.

Let $S \subseteq X$ be nonempty. If $S$ contains a point $x \notin \overline{\{p\}}$, then $\{x\}$
is open in $X$ and isolates $x$ in $S$. Otherwise $S \subseteq \overline{\{p\}}$. If $p \notin S$,
then $S$ is a singleton contained in $\overline{\{p\}} \setminus \{p\}$, so its unique point is
isolated in $S$. If $p \in S$ and $\overline{\{p\}} = \{p\}$, then $S = \{p\}$ and $p$ is isolated
in $S$. Finally, if $p \in S$ and $\overline{\{p\}} \setminus \{p\} = \{q\}$, then
$p \notin \overline{\{q\}}$ by T₀, so $X \setminus \overline{\{q\}}$ is an open neighbourhood of
$p$ whose intersection with $S \subseteq \{p, q\}$ is $\{p\}$, isolating $p$ in $S$. Thus every
nonempty subset of $X$ has an isolated point, so $X$ is scattered. $\blacksquare$
