---
name: Weakly contractible spaces are aspherical
kind: implication
hypotheses: [weakly-contractible]
conclusion: aspherical
status: lean
lean: TopologyByExample.LocalHomotopy.aspherical_of_weak
---
## Statement

Every [weakly contractible](../properties/weakly-contractible.md) space
is [aspherical](../properties/aspherical.md).

## Proof

Fix $n\ge2$ and a basepoint $x$. A map of the $n$-cube taking
the whole boundary to $x$ descends to a map on the quotient sphere $S^n$,
taking the collapsed boundary point $b$ to $x$. A nullhomotopy of this
sphere map gives an extension over the ball by viewing the ball as a cone.

To obtain a homotopy fixing the basepoint, move each point of $S^n$
along the straight segment in the ball to $b$ and apply the extension.
Pulling back to the cube contracts the original map relative to its
boundary. $\blacksquare$
