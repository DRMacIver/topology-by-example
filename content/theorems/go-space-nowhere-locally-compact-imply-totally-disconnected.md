---
name: 'Nowhere locally compact generalized ordered spaces are totally disconnected'
kind: implication
hypotheses: [go-space, nowhere-locally-compact]
conclusion: totally-disconnected
status: lean
lean: TopologyByExample.GeneralizedOrderedSpace.totallyDisconnected_of_nowhereLocallyCompact
---
## Statement

Every [nowhere locally compact](../properties/nowhere-locally-compact.md)
[generalized ordered space](../properties/go-space.md) is
[totally disconnected](../properties/totally-disconnected.md).

## Proof

Suppose a connected subset $C$ contains points $a<b$. The open rays
$(-\infty,b)$ and $(a,\infty)$ cover $C$ and both meet it, so $C$
meets $(a,b)$. In fact $(a,b)\subseteq C$, since a missing point
between $a$ and $b$ would separate $C$ by its two strict rays. Thus
$C$ has nonempty interior.

With the restricted order $C$ is a connected generalized ordered
space. Hence it is
[linearly orderable](go-space-connected-implies-linearly-orderable.md)
and [locally compact](connected-linearly-orderable-implies-locally-compact.md).
At an interior point of $C$, a compact neighbourhood in $C$ is also
a compact neighbourhood in the whole space, a contradiction.
$\blacksquare$
