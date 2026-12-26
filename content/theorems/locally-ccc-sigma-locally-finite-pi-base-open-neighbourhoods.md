---
name: 'Open neighbourhoods of countable $\pi$-weight'
kind: general
concerns:
  properties: [locally-ccc, sigma-locally-finite-pi-base, countable-pi-weight]
status: lean
lean: TopologyByExample.SigmaLocallyFinitePiBase.exists_open_of_locallyCCC
---
## Statement

Suppose $X$ is [locally ccc](../properties/locally-ccc.md) and has a
[σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md).
Every point has an open neighbourhood of [countable $\pi$-weight](../properties/countable-pi-weight.md).

## Proof

Take the interior of a neighbourhood with the countable chain condition.
The interior still has the countable chain condition since its open sets are
open in the neighbourhood. Thus it is [weakly Lindelöf](countable-chain-condition-implies-weakly-lindelof.md).
It also [inherits a σ-locally finite $\pi$-base](sigma-locally-finite-pi-base-open-subspace.md)
as an open subspace of $X$. Together these conditions give
[countable $\pi$-weight](weakly-lindelof-sigma-locally-finite-pi-base-imply-countable-pi-weight.md). $\blacksquare$
