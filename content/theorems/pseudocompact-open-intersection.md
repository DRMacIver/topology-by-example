---
name: 'Common closure points of decreasing open sets'
kind: general
concerns:
  properties: [completely-regular, pseudocompact]
status: lean
lean: TopologyByExample.OpenClusters.decreasing
---
## Statement

Let $X$ be [completely regular](../properties/completely-regular.md)
and [pseudocompact](../properties/pseudocompact.md). If $(U_n)$ is a
decreasing sequence of nonempty open sets, then
$\bigcap_n\overline{U_n}\ne\varnothing$.

## Proof

If the intersection were empty, each $x$ would have a neighbourhood
missing some $U_n$ and hence all $U_m$ for $m\ge n$. This would be
an infinite [locally finite family of nonempty open sets](pseudocompact-locally-finite-open.md). $\blacksquare$
