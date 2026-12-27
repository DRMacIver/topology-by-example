---
name: Fixed points via the suspended complex projective plane
kind: general
concerns: {properties: [fixed-point-property, compact, cw-complex], spaces: [suspended-complex-projective-plane]}
status: lean
lean: TopologyByExample.CWPower.fixed_of_negative
---
## Statement

Let $X$ be a [compact](../properties/compact.md)
[CW complex](../properties/cw-complex.md). If a continuous map
from $X$ to the
[suspension of the complex projective plane](../spaces/suspended-complex-projective-plane/index.md)
induces homology isomorphisms over $\mathbb Z$, $\mathbb Q$ and
$\mathbb F_2$ in all degrees, then $X$ has the
[fixed-point property](../properties/fixed-point-property.md).

## Proof

Every continuous self-map has
[odd Lefschetz number](suspended-plane-homology-lefschetz.md).
In particular its Lefschetz number is nonzero. The Lefschetz
fixed-point theorem applies since $X$ is a compact CW complex.
$\blacksquare$
