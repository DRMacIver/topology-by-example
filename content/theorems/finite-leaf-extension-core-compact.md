---
name: Core compactness of a private sequence extension
kind: transfer
operator: finite-leaf-extension
rule: iff-all
property: core-compact
status: lean
lean: TopologyByExample.FiniteLeafExtension.coreCompactSpace_iff
---
## Statement

The [private sequence extension](../operators/finite-leaf-extension.md) $L(X)$ is [core-compact](../properties/core-compact.md) if and only if $X$ is.

## Proof

The space $X$ is a retract of $L(X)$ under the projection, and retracts of core-compact spaces are core-compact.

Let $I$ be a countably infinite indiscrete space with points $0,1,2,\dots$, and let $Y=X\times I$. Write $D(Y)$ for the
[Alexandroff duplicate](../operators/alexandroff-duplicate.md) of $Y$, with points $(y,0)$ and isolated points $(y,1)$.
Map $L(X)$ to $D(Y)$ by sending $x$ to $((x,0),0)$ and $d(x,n)$ to $((x,n),1)$. Map $D(Y)$ to $L(X)$ by sending
$((x,n),0)$ to $x$ and $((x,n),1)$ to $d(x,n)$. Open subsets of $Y$ have the form $U\times I$, so basic neighbourhoods
correspond under these maps up to finitely many isolated points, and both maps are continuous. The composite
$L(X)\to D(Y)\to L(X)$ is the identity, so $L(X)$ is a retract of $D(Y)$.

If $X$ is core-compact, so is the product $Y$ with the compact, locally compact space $I$. Then
[so is the duplicate](alexandroff-duplicate-core-compact.md) $D(Y)$, and so is its retract $L(X)$. $\blacksquare$
