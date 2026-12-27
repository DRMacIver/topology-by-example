---
name: Countably many images of one space with Lindelöf square
kind: general
concerns: {properties: [lindelof-square]}
status: lean
lean: TopologyByExample.LindelofSquare.of_images
---
## Statement

Suppose $X$ has a [Lindelöf square](../properties/lindelof-square.md) and $Y$ is covered by the ranges of countably
many continuous maps $f_i:X\to Y$. Then $Y$ has a Lindelöf square.

## Proof

The ranges of the maps $f_i\times f_j$ cover $Y^2$. Each range is Lindelöf
as a continuous image of $X^2$. Choose a countable subcover on each range
and take the union over all pairs $(i,j)$. $\blacksquare$
