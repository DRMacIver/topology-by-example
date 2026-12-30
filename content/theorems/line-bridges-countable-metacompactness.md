---
name: 'A space with a dense row of bridges is not countably metacompact'
kind: general
concerns:
  properties: [countably-metacompact, baire, countable-pi-weight]
status: lean
lean: TopologyByExample.LineBridges.Rows.not_countably_metacompact
---
## Statement

In the [construction by rows of bridges](line-bridges-constant.md)
suppose one row of marks $\{p_{in}:n\in\mathbb N\}$ is dense in $Y$.
Then the enlarged space is not
[countably metacompact](../properties/countably-metacompact.md).

## Proof

The real charts around marks in the dense row are open Baire
subspaces with dense union. Thus the whole space is
[Baire](../properties/baire.md). Indeed, given a sequence of
dense open sets, their intersection is dense in each of these
charts, so is dense in the whole space.

As in the [dimension calculation](line-bridges-infinite-dimension.md),
these charts give countable $\pi$-weight and the closed discrete
set of bridges meets the closure of every nonempty open set
infinitely often. Apply the
[Baire obstruction](closed-discrete-open-closures-baire.md).
$\blacksquare$
