---
name: Every T0 space with a dispersion point has a closed point
kind: implication
hypotheses: [t0, has-dispersion-point]
conclusion: has-closed-point
status: lean
lean: TopologyByExample.SampleTrivialResolutions.hasClosedPoint_of_t0_hasDispersionPoint
---
## Statement

Every [$T_0$](../properties/t0.md) space that [has a dispersion point](../properties/has-dispersion-point.md) [has a closed point](../properties/has-closed-point.md).

## Proof

Let $p$ be a dispersion point of $X$. If $\{p\}$ is closed, we are done. Otherwise pick $y \in \overline{\{p\}} \setminus \{p\}$. Because $X$ is $T_0$ and $y \neq p$, we cannot also have $p \in \overline{\{y\}}$, so $\overline{\{y\}} \subseteq X \setminus \{p\}$. Since $\overline{\{y\}}$ is connected and $X \setminus \{p\}$ is totally disconnected, $\overline{\{y\}} = \{y\}$, so $y$ is a closed point. $\blacksquare$
