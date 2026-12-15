---
name: Countable π-character passes to the first factor when the second is nonempty
kind: transfer
operator: product
clauses:
  - [~result.countable-pi-character, arg1.countable-pi-character]
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.CountablePiCharacter.fst
---
## Statement

If the [product](../operators/product.md) $X\times Y$ has [countable $\pi$-character](../properties/countable-pi-character.md) and
$Y$ is nonempty, then $X$ has countable $\pi$-character.

## Proof

For a point of $X$ choose a point of the product above it, using
nonemptiness of $Y$. Project a countable local $\pi$-base there onto $X$.
The images are nonempty and open because the projection is an open map.
The inverse image of any open neighbourhood of the original point contains
a member of the chosen family, so that member projects inside the neighbourhood. $\blacksquare$
