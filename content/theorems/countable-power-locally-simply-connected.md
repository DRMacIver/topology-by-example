---
name: Locally simply connected countable powers of simply connected spaces
kind: transfer
operator: countable-power
clauses:
  - [~arg1.simply-connected, ~arg1.locally-simply-connected, result.locally-simply-connected]
lean_proof: "fun h g ↦ @TopologyByExample.LocalHomotopy.localSimple_power X _ h g"
status: lean
lean: TopologyByExample.LocalHomotopy.localSimple_power
---
## Statement

If $X$ is [simply connected](../properties/simply-connected.md)
and [locally simply connected](../properties/locally-simply-connected.md),
then its [countable power](../operators/countable-power.md)
is locally simply connected.

## Proof

Shrink each of the finitely many restricted coordinates of a basic
open neighbourhood to a simply connected open neighbourhood of the
corresponding coordinate of the point. Each unrestricted factor is
already simply connected. The smaller neighbourhood is therefore
[a product of simply connected spaces](products-of-simply-connected-spaces.md)
and is simply connected. $\blacksquare$
