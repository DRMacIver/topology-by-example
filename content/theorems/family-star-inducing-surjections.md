---
name: 'Selections of cover members for stars under inducing surjections'
kind: general
concerns:
  properties: [star-compact, star-lindelof]
status: lean
lean: TopologyByExample.StarCover.FamilyStar.induced_iff
---
## Statement

Let $f:X\to Y$ be a surjection under which the open sets in $X$ are
exactly the preimages of open sets in $Y$. For each of the properties
[star-compact](../properties/star-compact.md)
or [star-Lindelöf](../properties/star-lindelof.md),
$X$ has that property if and only if $Y$ does.

## Proof

*From $X$ to $Y$.* Apply [preservation by continuous surjections](family-star-continuous-images.md).

*From $Y$ to $X$.* Write an open cover of $X$ as the preimages of open
sets in $Y$. These form a cover by surjectivity. Choose a finite or
countable subfamily in $Y$ with full star of its union and take its
preimages. Each $f(x)$ lies in a cover member meeting the chosen union.
By surjectivity, its preimage contains $x$ and meets the union of the
chosen preimages. $\blacksquare$
