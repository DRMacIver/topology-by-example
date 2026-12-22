---
name: σ-compactness of a private extension
kind: transfer
operator: private-extension
rule: iff-all
property: sigma-compact
status: lean
lean: TopologyByExample.PrivateExtension.sigmaCompactSpace_iff
---
## Statement

The [private extension](../operators/private-extension.md) $P(X)$ is [σ-compact](../properties/sigma-compact.md) if and only if $X$ is.

## Proof

The space $X$ is closed in $P(X)$, so it inherits σ-compactness. Conversely, let $K\subseteq X$ be compact and let $\pi$ be
the projection. A family of open sets covering $\pi^{-1}(K)$ covers $K$, so finitely many members cover $K$. Each open set
that contains a point of $X$ contains both of its leaves, so these members cover $\pi^{-1}(K)$. Thus the preimages of
countably many compact sets covering $X$ are compact sets covering $P(X)$. $\blacksquare$
