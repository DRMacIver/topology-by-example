---
name: Square of the fortissimo space of cardinality $\aleph_1$
construction:
  operator: product
  args: [fortissimo-aleph-one, fortissimo-aleph-one]
lean:
  type: TopologyByExample.Fortissimo TopologyByExample.OmegaOne × TopologyByExample.Fortissimo TopologyByExample.OmegaOne
  module: TopologyByExample.Spaces.FortissimoSquare
forms:
  subject: 'the square of the fortissimo space of cardinality $\aleph_1$'
---
## Definition

Let $F$ be the [fortissimo space on the countable ordinals](../fortissimo-aleph-one/index.md).
Its points are the isolated ordinals below $\omega_1$ and one further
point $p$ whose open neighbourhoods are the sets containing $p$ with
countable complement. Give $F^2$ the [product topology](../../operators/product.md).

## Description

Covering $(p,p)$ leaves at most countably many rows and columns to
deal with. Remembering these lines gives the second player a
[winning Rothberger strategy](strategically-rothberger.md).
But a player who sees only the inning number and the last two covers
[can lose even with finite choices](2-markov-menger.md).
This contrasts with [the game on a single factor](../fortissimo-aleph-one/2-markov-menger.md),
where two covers suffice.

The [same square](results/separation.md) answers the
[question about memory in the Menger game](../../problems/two-markov-menger.md)
and its [three variants](../../problems/two-markov-menger-variants.md).
