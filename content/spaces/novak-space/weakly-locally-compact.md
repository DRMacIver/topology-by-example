---
value: false
status: lean
lean: TopologyByExample.NovakSpace.not_weaklyLocallyCompactSpace
---
## Proof

Every [compact subset of $X$ is finite](results/compact-subsets.md). If every point of $X$ had a compact neighbourhood, then every point would have a finite neighbourhood. Since $X$ is [Hausdorff](t2.md), finite sets are discrete and removing the finitely many other points from a finite neighbourhood leaves an open singleton; hence $X$ would be discrete. Because $X$ is [countably compact](countably-compact.md), a discrete topology would force $X$ to be finite, whereas $X$ has [cardinality $2^{\mathfrak{c}}$](results/cardinality.md). $\blacksquare$
