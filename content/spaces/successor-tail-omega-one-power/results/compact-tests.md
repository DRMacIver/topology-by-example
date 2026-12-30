---
name: Compact tests in arbitrary powers
status: lean
lean: TopologyByExample.OmegaOneEventualSuccessors.continuous_pi_iff_order
order: 1
---
## Statement

For every index set $I$ and every compactly generated space $D$, a function
$D\to\omega_1^I$ is continuous for the product of the successor-tail
topologies exactly when it is continuous for the product of the order
topologies.

## Proof

In either product, continuity is equivalent to continuity in every
coordinate. Apply the [single-coordinate result](../../successor-tail-omega-one/results/compact-tests.md)
to each coordinate function. $\blacksquare$
