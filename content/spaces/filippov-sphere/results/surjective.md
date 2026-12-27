---
name: Every point has a preimage
status: lean
lean: TopologyByExample.FilippovSphere.surjective_projection
---
## Statement

The projection $P:X\to S^2$ is onto.

## Proof

The point at infinity maps to the pole. Every other point is $j(z)$ with $z\in D$. The [direction equations](../../filippov-disk/index.md) have a solution over $z$. Use the direction from $p$ to $z$ at every $p\in L$ different from $z$, and any unit vector at $z$ if $z\in L$. $\blacksquare$
