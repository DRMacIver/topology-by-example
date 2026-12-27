---
name: 'Normality for closed sets of tests'
order: 5
status: lean
lean: TopologyByExample.BranchBox.normal_iff
when: [closed]
---
## Statement

If $A$ is closed in Baire space, $X_A$ is normal if and only
if $A$ is countable.

## Proof

*Countably many tests give normality.* The power is
[completely metrizable](../values/completely-metrizable.md).

*Normality forces countability.* An uncountable closed subset of the Polish space $B$ contains
a copy of Cantor space by the perfect set theorem. The
[graph argument](../values/normal.md) then rules out
normality. $\blacksquare$
