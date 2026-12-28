---
name: A small diagonal excludes copies of $\beta\mathbb N$
kind: implication
hypotheses: [small-diagonal]
conclusion: ~contains-beta-nat
status: lean
lean: TopologyByExample.SmallDiagonal.not_containsBetaNat
---
## Statement

No space with a [small diagonal](../properties/small-diagonal.md)
[contains a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md).

## Proof

A copy of $\beta\mathbb N$ would [inherit the small diagonal
property](small-diagonal-injections.md). As a compact Hausdorff space it would
then have [countable tightness](compact-t2-small-diagonal-imply-countable-tightness.md).
But [$\beta\mathbb N$ fails countable tightness](contains-beta-nat-implies-not-countable-tightness.md).
$\blacksquare$
