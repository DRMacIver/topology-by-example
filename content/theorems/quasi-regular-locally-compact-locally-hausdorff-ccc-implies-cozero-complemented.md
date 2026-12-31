---
name: Quasi-regular locally compact locally Hausdorff spaces with the countable chain condition are cozero complemented
kind: implication
hypotheses: [locally-compact, locally-hausdorff, quasi-regular, countable-chain-condition]
conclusion: cozero-complemented
status: lean
lean: TopologyByExample.LocalCozero.complemented_compact
---
## Statement

A [locally compact](../properties/locally-compact.md),
[locally Hausdorff](../properties/locally-hausdorff.md),
[quasi-regular](../properties/quasi-regular.md) space satisfying the
[countable chain condition](../properties/countable-chain-condition.md)
is [cozero complemented](../properties/cozero-complemented.md).

## Proof

Choose a compact neighbourhood inside a Hausdorff neighbourhood at
each point. These compact Hausdorff neighbourhoods are
[normal](compact-t2-implies-normal.md), hence completely regular. For any cozero set $U$, the open set
$X\setminus\overline U$ therefore contains a
[dense cozero subset](quasi-regular-local-dense-cozero.md) $V$.
Then $U$ and $V$ are disjoint and $\overline{U\cup V}=X$.
$\blacksquare$
