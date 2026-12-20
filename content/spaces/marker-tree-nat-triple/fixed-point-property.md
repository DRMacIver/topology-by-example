---
value: true
status: lean
lean: TopologyByExample.MarkedSheets.MarkerTripleNat.fixedPointProperty
---
## Proof

Let $f:X\to X$ be continuous. If $f(p)=p$ then $p$ is fixed. Suppose $f(p)\ne p$. In each sheet take the copies of complete Erdős space through the origins of pieces at depth at least two. Their union is dense in that sheet by the [branch argument for the marked tree](../marker-tree-nat-rigid/fixed-point-property.md). Each parametrisation $w\mapsto q(x(w),i)$ extends to a continuous map from the [complete Erdős dispersion space](../complete-erdos-dispersion-space/index.md) by sending infinity to $p$, since $\lVert x(w)\rVert\ge\lVert w\rVert$.

The composite of each extended map with $f$ takes infinity to $f(p)\ne p$. Since $X$ is a metric space and the [puncture is totally disconnected](has-dispersion-point.md), the [constancy criterion for the complete Erdős dispersion space](../complete-erdos-dispersion-space/fixed-point-property.md) makes every such composite constant. Continuity and density give $f\equiv f(p)$ on $X$, so $f(p)$ is fixed. $\blacksquare$
