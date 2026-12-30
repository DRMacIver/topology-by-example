---
name: 'Two $G_\delta$ properties on a countable closed partition'
kind: general
concerns:
  properties: [gdelta-space, gdelta-diagonal]
status: lean
lean: TopologyByExample.CantorUltrafilter.partition
---
## Statement

Let $X$ have a countable partition into closed subspaces $A_i$.
Each of the following properties holds in $X$ exactly when it
holds in every $A_i$.

* Being a [$G_\delta$ space](../properties/gdelta-space.md).
* Having a [$G_\delta$-diagonal](../properties/gdelta-diagonal.md).

## Proof

*From the space to the pieces.* Both properties pass to subspaces by
taking traces, in the second case in the square.

*From the pieces to the space.* The
[closed cover theorem](gdelta-space-closed-cover.md) deals with the
first property. Each $A_i$ is itself $G_\delta$ since its complement
is the union of all the other pieces. Thus the
[diagonal test](gdelta-diagonal-closed-cover.md) deals with the second. $\blacksquare$
