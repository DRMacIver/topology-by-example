---
name: Quasi-regular locally pseudometrizable spaces with the countable chain condition are cozero complemented
kind: implication
hypotheses: [locally-pseudometrizable, quasi-regular, countable-chain-condition]
conclusion: cozero-complemented
status: lean
lean: TopologyByExample.LocalCozero.complemented_metric
---
## Statement

A [locally pseudometrizable](../properties/locally-pseudometrizable.md),
[quasi-regular](../properties/quasi-regular.md) space satisfying the
[countable chain condition](../properties/countable-chain-condition.md)
is [cozero complemented](../properties/cozero-complemented.md).

## Proof

Pseudometrizable neighbourhoods are
[perfectly normal](pseudometrizable-implies-perfectly-normal.md),
hence completely regular. For any cozero set $U$, the open set
$X\setminus\overline U$ therefore contains a
[dense cozero subset](quasi-regular-local-dense-cozero.md) $V$.
Then $U$ and $V$ are disjoint and $\overline{U\cup V}=X$.
$\blacksquare$
