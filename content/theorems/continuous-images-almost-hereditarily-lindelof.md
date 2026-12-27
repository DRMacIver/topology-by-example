---
name: "Continuous images of almost hereditarily Lindelöf spaces"
kind: general
concerns: {properties: [almost-hereditarily-lindelof]}
status: lean
lean: TopologyByExample.AlmostHereditarilyLindelof.image
---
## Statement

Every continuous image of an [almost hereditarily Lindelöf](../properties/almost-hereditarily-lindelof.md) space is almost hereditarily Lindelöf.

## Proof

Given a continuous surjection $f:X\to Y$, pull the family of open
sets back to $X$ and select countably many inverse images. Their
closures map inside the closures of the corresponding open sets
of $Y$. These suffice by surjectivity. $\blacksquare$
