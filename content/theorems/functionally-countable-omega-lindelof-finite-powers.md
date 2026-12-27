---
name: Finite powers of functionally countable ω-Lindelöf spaces
kind: general
concerns: {properties: [functionally-countable, omega-lindelof, lindelof]}
status: lean
lean: TopologyByExample.FunctionallyCountable.finite_power
---
## Statement

Every finite power of a [functionally countable](../properties/functionally-countable.md)
[ω-Lindelöf](../properties/omega-lindelof.md) space is functionally countable.

## Proof

Every finite power is [Lindelöf](omega-lindelof-finite-powers.md).
The zeroth power is a singleton. Apply the [Lindelöf product theorem](product-functionally-countable-lindelof.md)
repeatedly, adjoining one more factor at each step. $\blacksquare$
