---
name: "Weight of the space of oscillating supports"
kind: general
concerns:
  spaces: [oscillating-supports]
  properties: [weight-at-most-c, countable-pi-character]
status: lean
lean: TopologyByExample.OscillatingSupports.weight_eq
---
## Statement

The [space of oscillating supports](../spaces/oscillating-supports/index.md)
has weight $\mathfrak c$.

## Proof

Finite cylinders give a [base of size at most $\mathfrak c$](../spaces/oscillating-supports/weight-at-most-c.md).
The [local $\pi$-character](oscillating-supports-pi-character.md)
at any point gives the same lower bound, since the nonempty members
of a base form a local $\pi$-base there. $\blacksquare$
