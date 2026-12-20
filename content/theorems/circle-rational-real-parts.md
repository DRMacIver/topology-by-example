---
name: 'Countably many points meeting every nondegenerate connected part of a circle'
kind: general
status: lean
lean: TopologyByExample.Crossing.circle_rational_marks
concerns:
  properties: [connected]
  spaces: [circle]
---
## Statement

The points with rational real part on the
[unit circle](../spaces/circle/index.md) in $\mathbb C$ form a countable
set meeting every [connected](../properties/connected.md) subset of
the circle with at least two points.

## Proof

The real coordinate is continuous. Each level set lies in a conjugate
pair, since fixing the real part fixes the square of the imaginary part.
The levels are finite and hence totally disconnected.
Apply the [dense level set criterion](light-real-countable-levels.md)
with $\mathbb Q$. $\blacksquare$
