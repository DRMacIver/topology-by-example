---
name: Lindelöf subspaces of σ-discrete spaces with a σ-locally finite network
kind: general
concerns: {properties: [sigma-discrete, sigma-locally-finite-network, lindelof, countable]}
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.countable_of_isLindelof
---
## Statement

Every [Lindelöf](../properties/lindelof.md) subspace of a
[σ-discrete](../properties/sigma-discrete.md) space with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
is [countable](../properties/countable.md).

## Proof

Intersect the discrete layers and the network members with the
subspace. This gives a countable cover by discrete sets and a
σ-locally finite network there. Since the subspace is Lindelöf, it has a
[countable network](sigma-locally-finite-network-lindelof-implies-countable-network.md),
so it is
[hereditarily separable](countable-network-implies-hereditarily-separable.md)
and has [countable spread](hereditarily-separable-implies-countable-spread.md).
Thus [each layer is countable](sigma-discrete-countable-spread-imply-countable.md),
as is their union. $\blacksquare$
