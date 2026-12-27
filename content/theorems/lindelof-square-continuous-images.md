---
name: Continuous images of spaces with a Lindelöf square
kind: general
concerns: {properties: [lindelof-square]}
status: lean
lean: TopologyByExample.LindelofSquare.image
---
## Statement

Every continuous image of a space with a [Lindelöf square](../properties/lindelof-square.md) also has a Lindelöf square.

## Proof

For a continuous surjection $f:X\to Y$ the map $f\times f$
is a continuous surjection from $X^2$ onto $Y^2$. Lindelöfness passes
to continuous images. $\blacksquare$
