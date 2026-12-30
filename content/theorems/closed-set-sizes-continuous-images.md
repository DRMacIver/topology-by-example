---
name: 'If every closed set is countable or cocountable, continuous maps to second countable $T_0$ spaces are constant off a countable set'
kind: general
concerns: {properties: [functionally-countable, second-countable, t0]}
status: lean
lean: TopologyByExample.Independence.ClosedSizes.constant_off_countable
---
## Statement

Suppose each closed set in $X$ is countable or has countable
complement. Every continuous map $f$ to a
[second countable](../properties/second-countable.md)
[$T_0$](../properties/t0.md) space is constant outside a countable
subset.

## Proof

For each basic open set of the target, discard its inverse image if that
set is countable and otherwise discard its complement. This discards only
countably many points in all. All remaining image points belong to
exactly the same basic open sets, so they are equal by $T_0$. $\blacksquare$

The image of $f$ is therefore countable. With $\mathbb R$ as the target,
this says that $X$ is
[functionally countable](../properties/functionally-countable.md).
