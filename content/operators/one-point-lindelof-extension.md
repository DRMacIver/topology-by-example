---
name: One-point Lindelöf extension
arity: 1
lean: TopologyByExample.LindelofExtension {arg1}
notation: 'L({arg1})'
phrase: the one-point Lindelöf extension of {arg1}
---
## Definition

For a space $X$ adjoin one point $\infty$. In the **one-point Lindelöf
extension** $L(X)=X\cup\{\infty\}$ a set $U$ is open if its trace on
$X$ is open and, whenever $\infty\in U$, its complement is countable.

The conditions pass to finite intersections by taking finite unions
of countable complements. For a union containing $\infty$ one member
already contains $\infty$, so the union still has countable complement.
The original space is an open subspace. The open neighbourhoods of
$\infty$ are exactly the complements of countable closed subsets of $X$.

## Notes

Every open cover has a member containing $\infty$. Covering the remaining
points one by one gives a countable subcover. In fact the second player
[can win the Rothberger game](../theorems/one-point-lindelof-extension-rothberger.md).

If $X$ is uncountable it is dense in $L(X)$, since every neighbourhood
of $\infty$ meets $X$. For countable $X$, the added point is isolated
and $L(X)$ is a disjoint sum of $X$ and a singleton.
When $X$ is a [countably compact](../properties/countably-compact.md)
space the [extension is compact](../theorems/one-point-lindelof-extension-compact.md).
For a [totally disconnected](../properties/totally-disconnected.md)
$T_1$ P-space without isolated points, $\infty$ is a
[dispersion point](../theorems/one-point-lindelof-extension-dispersion.md).
