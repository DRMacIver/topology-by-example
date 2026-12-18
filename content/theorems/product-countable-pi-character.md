---
name: Countable π-character is preserved by products of two spaces
kind: transfer
operator: product
clauses:
  - [~arg1.countable-pi-character, ~arg2.countable-pi-character, result.countable-pi-character]
status: lean
lean: TopologyByExample.CountablePiCharacter.prod
---
## Statement

If $X$ and $Y$ have [countable $\pi$-character](../properties/countable-pi-character.md), so does their [product](../operators/product.md) $X\times Y$.

## Proof

At $(x,y)$ take countable local $\pi$-bases $\mathcal B$ at $x$ and
$\mathcal C$ at $y$. The products $B\times C$ with $B\in\mathcal B$
and $C\in\mathcal C$ form a countable family of nonempty open sets.
Every neighbourhood of $(x,y)$ contains a product of neighbourhoods of
$x$ and $y$, hence contains one of these products. $\blacksquare$
