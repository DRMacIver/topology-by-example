---
name: Countable powers and weak contractibility
kind: transfer
operator: countable-power
rule: iff-all
property: weakly-contractible
status: lean
lean: TopologyByExample.LocalHomotopy.weakContractible_power
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb N}$
is [weakly contractible](../properties/weakly-contractible.md)
if and only if $X$ is.

## Proof

Suppose $X$ is weakly contractible. The power is nonempty and each
coordinate of a sphere map into it is nullhomotopic. Combining the
nullhomotopies coordinatewise gives a nullhomotopy into the product.

Conversely, if the power is weakly contractible, then $X$ is nonempty.
Follow any sphere map to $X$ by the diagonal map to $X^{\mathbb N}$,
contract there and project back to the first coordinate. $\blacksquare$
