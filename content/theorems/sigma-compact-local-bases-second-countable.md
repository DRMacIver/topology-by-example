---
name: Countable bases from σ-locally finite bases on neighbourhoods
kind: general
concerns:
  properties: [sigma-compact, sigma-locally-finite-base, second-countable]
status: lean
lean: TopologyByExample.secondCountable_of_sigmaCompact_of_local_base
---
## Statement

Let $X$ be [σ-compact](../properties/sigma-compact.md). If every point has
a neighbourhood with a [σ-locally finite base](../properties/sigma-locally-finite-base.md),
then $X$ is [second countable](../properties/second-countable.md).

## Proof

The space has [countable spread](sigma-compact-local-bases-countable-spread.md)
and hence satisfies the
[countable chain condition](countable-spread-implies-countable-chain-condition.md).
Every open subspace inherits this condition. In particular, the interior
of each of the given neighbourhoods satisfies it. Restricting the base of
the neighbourhood to its interior gives a σ-locally finite base there,
so the interior is
[second countable](countable-chain-condition-sigma-locally-finite-base-implies-second-countable.md).

Since $X$ is [Lindelöf](sigma-compact-implies-lindelof.md), countably many
of these interiors cover $X$. The union of their countable bases is a
countable base for $X$. $\blacksquare$
