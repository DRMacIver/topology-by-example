---
name: 'Maps from compactly generated spaces into powers are continuous exactly when they are continuous into the power of the order topology'
status: lean
lean: TopologyByExample.OmegaOneEventualSuccessors.continuous_pi_iff_order
order: 1
---
## Statement

For every index set $I$ and every
[compactly generated](../../../properties/k2-space.md) space $D$, a function
$D\to\omega_1^I$ is continuous for the product of the
[successor-tail topologies](../../successor-tail-omega-one/index.md) if and
only if it is continuous for the product of the order topologies.

## Proof

In either product, continuity is equivalent to continuity in every
coordinate. Apply the [single-coordinate result](../../successor-tail-omega-one/results/compact-tests.md)
to each coordinate function. $\blacksquare$
