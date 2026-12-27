---
name: "Counting open sets in continuous images"
kind: general
concerns: {properties: [countably-many-open-sets]}
status: lean
lean: TopologyByExample.CountablyManyOpenSets.image
---
## Statement

If $f\colon X\to Y$ is a continuous surjection and $X$ has
[countably many open sets](../properties/countably-many-open-sets.md), then so does $Y$.

## Proof

Inverse image under $f$ takes open sets to open sets by
continuity, and is injective by surjectivity of $f$. $\blacksquare$
