---
name: Countable π-character passes to the second factor when the first is nonempty
kind: transfer
operator: product
clauses:
  - [~result.countable-pi-character, arg2.countable-pi-character]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.CountablePiCharacter.snd
---
## Statement

If the [product](../operators/product.md) $X\times Y$ has [countable $\pi$-character](../properties/countable-pi-character.md) and
$X$ is nonempty, then $Y$ has countable $\pi$-character.

## Proof

For a point of $Y$ choose a point of the product above it, using
nonemptiness of $X$. Project a countable local $\pi$-base there onto $Y$.
The images are nonempty and open because the projection is an open map.
The inverse image of any open neighbourhood of the original point contains
a member of the chosen family, so that member projects inside the neighbourhood. $\blacksquare$
