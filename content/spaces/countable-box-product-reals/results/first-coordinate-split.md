---
name: Splitting off the first coordinate
status: lean
lean: TopologyByExample.BoxRealPower.headTailHomeomorph
---
## Statement

The countable box product $X$ of the reals is homeomorphic to $\mathbb R\times X$ by separating the first coordinate from the remaining sequence.

## Proof

The maps send $x$ to $(x(0),(x(n+1))_{n\in\mathbb N})$ and prepend the real coordinate in the reverse direction. A basic box corresponds exactly to the product of its first-coordinate open set and the box on all remaining coordinates. Thus both maps are continuous.
