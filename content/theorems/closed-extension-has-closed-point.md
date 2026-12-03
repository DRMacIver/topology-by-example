---
name: Closed extensions preserve having a closed point
kind: transfer
operator: closed-extension
rule: all-implies
property: has-closed-point
status: lean
lean: TopologyByExample.hasClosedPoint_closedExtension
---
## Statement

If $X$ [has a closed point](../properties/has-closed-point.md), then so does its
[closed extension](../operators/closed-extension.md).

## Proof

The inclusion of $X$ into its closed extension is a closed embedding, so the
image of a closed singleton in $X$ remains closed.
