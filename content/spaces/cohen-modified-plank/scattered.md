---
value: true
status: lean
lean: TopologyByExample.CohenModifiedPlank.scatteredSpace
---
Every nonempty subset of a well-ordered set has a least element, so the order topologies on $\omega_1$ and $\omega_1 + 1$ are scattered. Their product is therefore scattered: for any nonempty subset $S \subseteq \omega_1 \times (\omega_1 + 1)$, let $\alpha$ be the least first coordinate occurring in $S$, and let $\delta$ be the least second coordinate among points of $S$ with first coordinate $\alpha$; then $[0, \alpha] \times [0, \delta]$ is open in the product topology and meets $S$ only at $(\alpha, \delta)$. Refining a scattered topology preserves scatteredness, because a point isolated in a subspace remains isolated in any finer topology. Thus $X$ is scattered. $\blacksquare$
