---
name: Self-homeomorphisms of dense subspaces of extremally disconnected compact Hausdorff spaces extend to the whole space
kind: general
concerns: {properties: [extremally-disconnected, compact, t2, rigid]}
status: lean
lean: TopologyByExample.SpreadClosure.extend_homeo
---
## Statement

Let $X$ be a [compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
[extremally disconnected](../properties/extremally-disconnected.md) space. Every
self-homeomorphism of a dense subspace $S$ is the restriction of
a self-homeomorphism of $X$.

## Proof

View the map and its inverse as maps into $X$ and
[extend them continuously](extremally-disconnected-dense-continuous-extension.md).
Both compositions agree with the identity on $S$, hence on $X$ by
density and Hausdorffness. $\blacksquare$
