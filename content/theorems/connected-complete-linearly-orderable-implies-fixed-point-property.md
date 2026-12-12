---
name: Connected completely linearly orderable spaces have the fixed-point property
kind: implication
hypotheses: [connected, complete-linearly-orderable]
conclusion: fixed-point-property
status: lean
lean: TopologyByExample.fixedPointProperty_of_connected_completeLinearlyOrderable
---
## Statement

Every [connected](../properties/connected.md)
[completely linearly orderable](../properties/complete-linearly-orderable.md) space
has the [fixed-point property](../properties/fixed-point-property.md).

## Proof

For the given complete order let $a$ be its least point and $b$ its greatest. If $f$
is a continuous self-map without a fixed point, the sets $\{x:f(x)>x\}$ and
$\{x:f(x)<x\}$ partition the space. They are open by continuity and the order
topology. Both are nonempty since the first contains $a$ and the second contains $b$.
This contradicts connectedness. $\blacksquare$
