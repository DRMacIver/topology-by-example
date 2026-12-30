---
name: 'Proper retracts are singletons when all rows of marks are dense'
kind: general
concerns:
  properties: [closed-retracts, semi-hausdorff]
status: lean
lean: TopologyByExample.LineBridges.Rows.retract
---
## Statement

Form $X$ by adding a nonempty family of rows of
[line bridges](line-bridges-constant.md) to a Hausdorff space.
If each row of marks is dense in the original space then
every proper [retract](../properties/closed-retracts.md) of
$X$ is a singleton.

## Proof

A nonconstant retraction [has dense image](line-bridges-constant-or-dense.md)
and fixes each point of its image. The space
[is semi-Hausdorff](line-bridges-semi-hausdorff.md), so this
[forces the identity](semi-hausdorff-dense-fixed-points.md).
A constant retraction has a singleton image. $\blacksquare$
