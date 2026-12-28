---
name: Homotopy types of finite-range function spaces
kind: general
concerns:
  properties: [contractible, countable]
  spaces: [finite-range-evaluations]
status: lean
lean: TopologyByExample.BingFunctions.homotopyEquiv_iff
---
## Statement

For [finite-range function spaces](../spaces/finite-range-evaluations/index.md),
$X_A$ and $X_B$ are homotopy equivalent if and only if $A,B$
are both countable or have the same cardinality.

## Proof

*Given an equivalence*, contractibility gives the same
[countability condition](finite-range-contractible.md) on both
label sets. In the uncountable case the equivalence gives a
[bijection of labels](finite-range-bijections.md).

*Given the cardinal condition*, if both sets are countable, both
spaces are contractible and hence homotopy equivalent to a point.
A bijection of labels gives mutually inverse continuous maps by
[reindexing](finite-range-reindexing.md). $\blacksquare$
