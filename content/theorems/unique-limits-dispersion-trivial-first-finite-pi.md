---
name: "Finite fundamental groups from trivial first homology under unique sequential limits and countable dispersion"
kind: implication
hypotheses: [unique-sequential-limits, has-countable-dispersion-set, trivial-first-homology]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.DispersionCompact.finite_of_trivial
---
## Statement

A space $X$ with [unique sequential limits](../properties/unique-sequential-limits.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md)
has [finite fundamental groups](../properties/finite-fundamental-group.md)
if it has [trivial first homology](../properties/trivial-first-homology.md).

## Proof

By assumption $H_1(X;\mathbb Z)=0$.
By the [circle test](unique-limits-dispersion-circle-test.md), there is
no continuous injection of the circle into $X$. Thus every loop
[contracts fixing its basepoint](unique-limits-dispersion-loop.md),
so every fundamental group is trivial and hence finite. $\blacksquare$
