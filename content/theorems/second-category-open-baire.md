---
name: A nonempty open Baire subspace in a space of the second category
kind: general
concerns:
  properties: [second-category, baire]
status: lean
lean: TopologyByExample.exists_baire_open_of_second_category
---
## Statement

Every space of the [second category](../properties/second-category.md)
has a nonempty open subspace that is [Baire](../properties/baire.md).

## Proof

Let $M$ be the union of all open meagre sets. By Banach's category
theorem, $M$ is meagre. It cannot be dense, since its complement
would then be nowhere dense, making the whole space meagre.
Thus $Y=X\setminus\overline M$ is nonempty and open.
An open meagre subset of $Y$ is open and meagre in $X$, hence
contained in $M$ and therefore empty. This means $Y$ is Baire.
$\blacksquare$
