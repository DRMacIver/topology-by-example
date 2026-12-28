---
name: Closed initial unions in a discrete cover of a compactum
origin: here
status: open
axioms: [club-guessing-star]
literature_search: 'A search for weakly σ-discrete compacta found several different uses of the term and no unconditional answer about closed initial unions.'
properties: [compact, t2, sigma-discrete, weakly-sigma-discrete, delta-set-space]
combinations:
  - [compact, t2, sigma-discrete, ~weakly-sigma-discrete]
---
## Statement

Is there a ZFC example of a [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md) [σ-discrete](../properties/sigma-discrete.md)
space that is not [weakly σ-discrete](../properties/weakly-sigma-discrete.md)?
That is, can the space be covered by countably many discrete subspaces
without admitting such a cover in which all finite initial unions are closed?

An example must [fail the $\Delta$ property](../theorems/delta-set-space-sigma-discrete-t0-imply-weakly-sigma-discrete.md).
That failure alone does not suffice. The
[compactified stationary ladder space](../spaces/compact-stationary-ladders/index.md)
fails the $\Delta$ property and is weakly σ-discrete.

## A conditional example

Assume [club guessing with cofinal intersections](../axioms/club-guessing-star.md).
Take the [one-point compactification](../spaces/compact-good-ordinal-dowker/index.md)
of [Good’s ordinal Dowker space](../spaces/good-ordinal-dowker-space/index.md).
The original space is [σ-discrete](../spaces/good-ordinal-dowker-space/sigma-discrete.md),
and [so is its compactification](../theorems/one-point-compactification-sigma-discrete.md).

The ordinal space is normal and fails to be
[countably metacompact](../spaces/good-ordinal-dowker-space/countably-metacompact.md).
If it were weakly σ-discrete, it would be
[countably paracompact](../theorems/normal-weakly-sigma-discrete-imply-countably-paracompact.md),
hence [countably metacompact](../theorems/countably-paracompact-implies-countably-metacompact.md).
The failure of weak σ-discreteness
[persists in its compactification](../theorems/one-point-compactification-weakly-sigma-discrete.md).
