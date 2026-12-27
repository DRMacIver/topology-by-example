---
name: 'Homeomorphism type of the nonempty clopen subsets'
when: [countable]
status: lean
lean: TopologyByExample.SplitPower.SplitSet.clopen
order: 12
---
## Statement

In a countable power $X^I$, every nonempty clopen subset is
homeomorphic to $X^I$.

## Proof

The [first countable](../values/first-countable.md)
[compact](../values/compact.md) [Hausdorff](../values/t2.md)
power has [no isolated points](../values/not-isolated.md).
Each nonempty open set contains an [open copy](copies.md) of the
whole power. Thus a nonempty clopen subset
[absorbs its complement](../../../theorems/clopen-absorption-first-countable.md). $\blacksquare$
