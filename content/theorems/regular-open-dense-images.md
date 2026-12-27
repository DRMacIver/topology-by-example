---
name: "Counting regular open sets on dense images"
kind: general
concerns: {properties: [countably-many-regular-open-sets]}
status: lean
lean: TopologyByExample.CountablyManyRegularOpenSets.dense_image
---
## Statement

Let $f\colon X\to Y$ be continuous with dense range. If $X$ has
[countably many regular open sets](../properties/countably-many-regular-open-sets.md),
then so does $Y$.

## Proof

A pairwise disjoint family of nonempty open sets of $Y$ pulls back
to a family of the same kind in $X$. Density of the range guarantees
that each inverse image is nonempty. The conclusion follows from the
[finite regular open algebra criterion](finite-regular-open-algebra.md). $\blacksquare$
