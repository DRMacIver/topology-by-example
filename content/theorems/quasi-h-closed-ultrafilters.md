---
name: An ultrafilter criterion for quasi-H-closedness
kind: general
concerns:
  properties: [quasi-h-closed]
status: lean
lean: TopologyByExample.QuasiHClosedSpace.iff_ultrafilter
---
## Statement

A point $x$ is a *$\theta$-limit* of an ultrafilter $\mathcal F$ on $X$ if
$\overline U\in\mathcal F$ for every open neighbourhood $U$ of $x$.
The space $X$ is [quasi-H-closed](../properties/quasi-h-closed.md) if and only if
every ultrafilter on $X$ has a $\theta$-limit.

## Proof

*From quasi-H-closedness to $\theta$-limits.* If $\mathcal F$ has no $\theta$-limit,
choose for each $x\in X$ an open neighbourhood $U_x$ with $\overline{U_x}\notin\mathcal F$.
The complements of these closures belong to $\mathcal F$, so any finite intersection
of them is nonempty. No finite selection of the closures covers $X$.

*From $\theta$-limits to quasi-H-closedness.* Suppose an open cover has no finite subfamily
whose closures cover $X$. The complements of all the closures then have the finite
intersection property and extend to an ultrafilter. At a $\theta$-limit of this
ultrafilter take a cover member containing the point. Both its closure and the complement
of its closure belong to the ultrafilter, a contradiction. $\blacksquare$
