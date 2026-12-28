---
name: Closed points in uncountable spaces with a small diagonal
kind: implication
hypotheses: [small-diagonal, ~countable]
conclusion: has-closed-point
status: lean
lean: TopologyByExample.SmallDiagonal.hasClosedPoint
---
## Statement

Every [uncountable](../properties/countable.md) space with
[a small diagonal](../properties/small-diagonal.md) has
[a closed point](../properties/has-closed-point.md).

## Proof

There is a [countable set](small-diagonal-support.md) containing
both endpoints of every nontrivial specialisation. Take a point
$x$ outside that set. No other point lies in the closure of
$\{x\}$, so $\{x\}$ is closed. $\blacksquare$
