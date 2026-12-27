---
name: 'Counting the tests'
order: 15
status: lean
lean: TopologyByExample.FiniteTests.Data.basic_cases
---
## Statement

Each of [countable tightness](../../../properties/countable-tightness.md),
[first countability](../../../properties/first-countable.md) and
[metrizability](../../../properties/metrizable.md) is equivalent to
countability of $I$.

## Proof

*Sufficiency.* Exhaust $I$ by increasing finite sets $E_n$. At stage
$n$ use $V(y,E_n,n)$ at the tips and singletons at the records.
At a tip the star is its prescribed neighbourhood. A record of
height less than $n$ belongs only to its singleton. This gives a
[development](../values/developable.md).

Choose for each tip one of the $E_n$ identifying it. In any pair
the smaller test set distinguishes the tips. This gives
[collectionwise normality](expansions.md), and the
[metrization theorem](../../../theorems/collectionwise-normal-t1-developable-implies-metrizable.md)
applies. Metrizability gives the other two properties.

*Necessity.* The [local cardinal calculation](invariants.md) forces
$I$ to be countable even under countable tightness. $\blacksquare$
