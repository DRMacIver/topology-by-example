---
name: "Networks on separable subspaces of the space of oscillating supports"
kind: general
concerns:
  spaces: [oscillating-supports]
  properties: [countable-network, separable]
status: lean
lean: TopologyByExample.OscillatingSupports.countableNetwork
---
## Statement

Every [separable](../properties/separable.md) subspace of the
[space of oscillating supports](../spaces/oscillating-supports/index.md)
has a [countable network](../properties/countable-network.md).

## Proof

Fix a countable dense set in the subspace and take an upper bound
$\beta<\omega_1$ for the ranks of its representatives. Above that
bound every bit is zero on this dense set, hence everywhere in the
subspace by continuity. Thus in the
[network of finite tests](oscillating-supports-network-weight.md)
only tests at ranks at most $\beta$ are needed. Their finite
conjunctions give a countable network on the subspace. $\blacksquare$
