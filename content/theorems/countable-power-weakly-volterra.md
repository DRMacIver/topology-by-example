---
name: 'The weak Volterra property descends from a countable power'
kind: transfer
operator: countable-power
clauses:
  - [~result.weakly-volterra, arg1.weakly-volterra]
status: lean
lean: TopologyByExample.WeaklyVolterraSpace.of_power
---
## Statement

If the [countable power](../operators/countable-power.md) $X^{\mathbb N}$
is [weakly Volterra](../properties/weakly-volterra.md), then $X$ is
weakly Volterra.

## Proof

The first projection is continuous and open. Thus the conclusion follows
by [preservation under continuous open maps](open-image-weakly-volterra.md). $\blacksquare$
