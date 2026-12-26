---
name: Closed families of isolated points
kind: general
concerns: {properties: [functionally-countable]}
status: lean
lean: TopologyByExample.FunctionallyCountable.countable_isolated
---
## Statement

In a [functionally countable](../properties/functionally-countable.md) space $E$, every closed set consisting of isolated points of $E$
is countable.

## Proof

Let $D$ be such a set. It is both closed and open, so every real function
on $D$ extends continuously by zero to $E$. Thus $D$ is functionally
countable. Being discrete, it is
[countable](functionally-countable-submetrizable-implies-countable.md). $\blacksquare$
