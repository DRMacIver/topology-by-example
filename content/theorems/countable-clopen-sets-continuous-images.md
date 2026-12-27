---
name: "Counting clopen sets in continuous images"
kind: general
concerns: {properties: [countably-many-clopen-sets]}
status: lean
lean: TopologyByExample.CountablyManyClopenSets.image
---
## Statement

If $f\colon X\to Y$ is a continuous surjection and $X$ has
[countably many clopen sets](../properties/countably-many-clopen-sets.md), then so does $Y$.

## Proof

Inverse image under $f$ takes clopen sets to clopen sets by
continuity, and is injective by surjectivity of $f$. $\blacksquare$
