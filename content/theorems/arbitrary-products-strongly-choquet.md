---
name: 'Arbitrary products of strongly Choquet spaces'
kind: general
status: lean
lean: TopologyByExample.WideDiscrete.Turns.strong
concerns:
  properties: [strongly-choquet]
---
## Statement

Any product of [strongly Choquet](../properties/strongly-choquet.md)
spaces is strongly Choquet.

## Proof

Fix a winning strategy in every factor. At each marked open set
$(x,U)$ choose a basic cylinder about $x$ inside $U$, taking the
unrestricted factors to be the whole spaces. Whenever a coordinate
is restricted in such a cylinder, start a play in that factor.
At each subsequent turn, including the starting turn, give each
active play the current marked coordinate and its cylinder
neighbourhood. Intersect the inverse images of all the replies.
Only finitely many plays have started, and the ones started on
this turn ensure the reply is contained in $U$.

The next cylinder is contained in the previous reply. Its
projection to a coordinate is exactly its neighbourhood there,
since all other coordinates may be held at their marked values.
Thus all the plays are legal. In each coordinate ever used,
take a point common to the moves of the first play in that
coordinate. All earlier cylinders were unrestricted there.
In unused coordinates take the first marked point. The resulting
tuple belongs to every marked open set. $\blacksquare$
