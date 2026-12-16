---
name: Maps from first-countable spaces meeting the core
kind: general
concerns:
  properties: [first-countable, connected, rigid]
status: lean
lean: TopologyByExample.RigidStarTree.trapped
---
## Statement

In the [extension $B=K\sqcup Y$](rigid-cylinder-block.md), a continuous
map from a [connected](../properties/connected.md)
[first-countable](../properties/first-countable.md) space into $B$
whose image meets $K$ is constant.

## Proof

Let $a$ be a point of the image in $K$. The fibre over $a$ is closed.
If it were not open, some sequence outside the fibre would converge
to a point in it. The images would converge to $a$. But the complement
in $K$ of the countable set of these images that belong to $K$ is an
open neighbourhood of $a$ in $B$ missing the entire sequence. Thus
the fibre is also open, and connectedness finishes the proof.
$\blacksquare$
