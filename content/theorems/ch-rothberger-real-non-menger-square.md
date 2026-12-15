---
name: Under CH a Rothberger set of reals can have a non-Menger square
kind: general
status: lean
axioms: [ch]
lean: TopologyByExample.ForbiddenTriples.special_luzin_real_counter
concerns:
  properties: [rothberger, menger]
  spaces: [special-luzin-set, special-luzin-square, real-line]
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). There is a
[Rothberger](../properties/rothberger.md) subspace $S$ of the real line
such that $S\times S$ is not [Menger](../properties/menger.md).

## Proof

The [special Luzin set](../spaces/special-luzin-set/index.md) $L$ is
[Rothberger](../spaces/special-luzin-set/rothberger.md) and
[its square is not Menger](../spaces/special-luzin-square/menger.md).
A bijection between $\mathbb Z$ and $\mathbb N$ applied in each coordinate
gives a homeomorphism from $\mathbb Z^{\mathbb N}$ to Baire space.
Embed Baire space in the real line and take $S$ to be the image of $L$.
The resulting homeomorphisms of the sets and of their squares transport
open covers and selections in both directions. $\blacksquare$
