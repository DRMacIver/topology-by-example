---
name: 'Spread and hereditary cardinal functions'
order: 2
status: lean
lean: TopologyByExample.WideDiscrete.hereditary_eq
---
## Statement

Spread, hereditary density and hereditary Lindelöf degree of $X^I$
all equal $|I|$.

## Proof

For distinct $a,b\in X$ take the points equal to $a$ except at one
coordinate, where they take value $b$. These form a discrete
subspace of size $|I|$. For the upper bounds, every subspace
inherits a base of size at most the [weight](local.md) of the power.
$\blacksquare$
