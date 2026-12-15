---
name: Countable π-character passes from a one-point compactification to the space
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.countable-pi-character, arg1.countable-pi-character]
status: lean
lean: TopologyByExample.CountablePiCharacter.onePoint
---
## Statement

If the [one-point compactification](../operators/one-point-compactification.md)
$X^*$ has [countable $\pi$-character](../properties/countable-pi-character.md), then so does $X$.

## Proof

For $x\in X$ choose a countable local $\pi$-base at $x$ in $X^*$.
Retain the members missing the point at infinity. Each open neighbourhood
of $x$ in $X$ is open in $X^*$, so it contains one of the retained sets. $\blacksquare$
