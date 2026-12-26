---
name: Connectedness of a half-cylinder remainder
kind: general
concerns: {properties: [compact, connected]}
status: lean
lean: TopologyByExample.HalfCylinder.preconnectedSpace
---
## Statement

Let $K$ be [compact](../properties/compact.md) and not the union of
two disjoint nonempty open sets. Then the
[remainder](half-cylinder-compact.md) $R(K)$ of $H(K)=[0,\infty)\times K$
cannot be split into two disjoint nonempty open sets.

## Proof

For $r\ge 0$, let $C_r$ be the closure in $\beta H(K)$ of the
canonical image of $[r,\infty)\times K$. Each $C_r$ is preconnected,
since this holds for the product, its continuous image and the closure
of that image.

The remainder is the [intersection](half-cylinder-compact.md) of
these decreasing compact sets. If it split into two disjoint nonempty
relatively open sets, the pieces would also be closed in $\beta H(K)$.
Choose disjoint open neighbourhoods of them by normality. Some $C_r$
lies in the union of the neighbourhoods, since otherwise compactness
would give a point of the intersection outside the union. But that
$C_r$ meets both neighbourhoods, a contradiction. $\blacksquare$
