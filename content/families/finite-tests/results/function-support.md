---
name: 'Continuous functions on the tips'
order: 11
when: [small-columns]
status: lean
lean: TopologyByExample.FiniteTests.Data.SmallColumns.function_support
---
## Statement

Suppose each test has countable range. For every continuous function
$f$ into a space with a [regular $G_\delta$-diagonal](../../../properties/regular-gdelta-diagonal.md),
countably many tests determine $f$ on the tips.

## Proof

Choose countably many open neighbourhoods of the target diagonal
whose closures intersect in that diagonal. Pull each back by
$f\times f$ and take the union of the countable test sets given
by the [square criterion](square-support.md). Two tips agreeing
on these tests have their pair in all the closures of the inverse
images. Continuity places the image pair in all the original
closures and hence on the diagonal. $\blacksquare$
