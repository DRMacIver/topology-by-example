---
name: 'Local injective path connectedness of a cofinite layer extension'
kind: transfer
operator: cofinite-layer
clauses:
  - [result.locally-injectively-path-connected]
status: lean
lean: TopologyByExample.CofiniteLayer.locallyInjectivelyPathConnected
---
## Statement

Every [cofinite layer extension](../operators/cofinite-layer.md) is
[locally injectively path connected](../properties/locally-injectively-path-connected.md).

## Proof

Every nonempty open subset $U$ contains all but finitely many points of
the added layer. For distinct $x,y\in U$, map the endpoints of $[0,1]$
to $x,y$ and inject $(0,1)$ into the added points of $U$ other than
$x,y$. There are still continuum many such points. Each nonempty open
set in $U$ contains all but finitely many of these points, so its inverse
image is cofinite and thus open in $[0,1]$. This gives an injective path
in $U$, as required. $\blacksquare$
