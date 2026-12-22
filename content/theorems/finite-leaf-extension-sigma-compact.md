---
name: σ-compactness of a private sequence extension
kind: transfer
operator: finite-leaf-extension
rule: iff-all
property: sigma-compact
status: lean
lean: TopologyByExample.FiniteLeafExtension.sigmaCompactSpace_iff
---
## Statement

The [private sequence extension](../operators/finite-leaf-extension.md) $L(X)$ is [σ-compact](../properties/sigma-compact.md) if and only if $X$ is.

## Proof

The space $X$ is closed in $L(X)$, so it inherits σ-compactness. Conversely, let $\pi$ be the projection and let
$K\subseteq X$ be compact. Given a cover of $\pi^{-1}(K)$ by open sets, each point of $K$ has a neighbourhood $W$ such that
one member contains all but finitely many points of $\pi^{-1}(W)$. Finitely many of the sets $W$ cover $K$, so finitely
many members cover all but finitely many points of $\pi^{-1}(K)$, and finitely many more cover the rest. Thus the
preimages of countably many compact sets covering $X$ are compact sets covering $L(X)$. $\blacksquare$
