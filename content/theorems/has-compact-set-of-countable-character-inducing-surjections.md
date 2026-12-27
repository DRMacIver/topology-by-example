---
name: Nonempty compact sets of countable character under inducing surjections
kind: general
concerns:
  properties: [has-compact-set-of-countable-character]
status: lean
lean: TopologyByExample.HasCompactSetOfCountableCharacter.induced_iff
---
## Statement

Suppose $f\colon X\to Y$ is onto and the open sets of $X$ are precisely
the preimages of open sets of $Y$. Then $X$ has [a nonempty compact set of countable character](../properties/has-compact-set-of-countable-character.md) if and only if $Y$ does.

## Proof

The map is continuous, open and closed, since surjectivity gives
$f[f^{-1}(A)]=A$ and the description using preimages holds for
closed sets as well. The fibres are indiscrete, hence compact.
Thus the [proper map theorem](has-compact-set-of-countable-character-proper-preimages.md)
gives the implication from $Y$ to $X$.
The [open map theorem](has-compact-set-of-countable-character-open-images.md) gives the reverse implication. $\blacksquare$
