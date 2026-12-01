---
value: false
status: lean
lean: TopologyByExample.CollapsedErdosInfinity.not_sigmaCompactSpace
---
Suppose $Y$ were σ-compact. By [perfect normality](perfectly-normal.md),
$\{q\}$ is a $G_\delta$ set, so its complement is a countable union of closed
sets. Each of those closed sets is σ-compact, by intersecting it with a
countable compact cover of $Y$. Hence $Y\setminus\{q\}$ is σ-compact.

The restriction of $\pi$ gives a homeomorphism
$X\setminus A\to Y\setminus\{q\}$, as shown in the
[dispersion-point proof](has-dispersion-point.md). Thus $X\setminus A$ is
σ-compact. The countable set $A$ is a countable union of compact singletons.
Combining these covers would make $X$ σ-compact, contrary to its
[non-σ-compactness](../complete-erdos-dispersion-space/sigma-compact.md).
$\blacksquare$
