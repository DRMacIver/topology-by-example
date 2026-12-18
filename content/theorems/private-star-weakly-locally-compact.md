---
name: Weak local compactness of private stars
kind: transfer
operator: private-star
rule: iff-all
property: weakly-locally-compact
status: lean
lean: TopologyByExample.PrivateStar.weaklyLocallyCompact_iff
---
## Statement

The [private star](../operators/private-star.md) is weakly locally compact
if and only if $X$ is weakly locally compact.

## Proof

Suppose $X$ is weakly locally compact. A compact neighbourhood in
the open [private extension](private-extension-weakly-locally-compact.md)
remains one in the star. The root has the compact neighbourhood $R$,
since any open set containing $r$ contains $R$. Conversely, intersect
a compact neighbourhood of a point of $X$ with the closed subspace $X$. $\blacksquare$
