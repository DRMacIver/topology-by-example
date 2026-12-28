---
name: Countable neighbourhoods in the Katětov extension
kind: transfer
operator: katetov-extension
clauses:
  - [~arg1.countable, result.locally-countable]
status: lean
lean: TopologyByExample.KatetovExtension.locallyCountable
lean_proof: fun h ↦ @TopologyByExample.KatetovExtension.locallyCountable _ _ h
---
## Statement

The [Katětov extension](../operators/katetov-extension.md) of a
[countable](../properties/countable.md) space is
[locally countable](../properties/locally-countable.md).

## Proof

At each point $y$ the set $X\cup\{y\}$ is open, since its trace
on $X$ is all of $X$. It is countable when $X$ is. $\blacksquare$
