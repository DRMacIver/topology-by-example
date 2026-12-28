---
name: Hušek’s small diagonal problem
origin: literature
status: open
axioms: [ch, pfa]
properties: [compact, t2, small-diagonal, metrizable, lindelof-deleted-square]
combinations:
  - [compact, t2, small-diagonal, ~metrizable]
  - [compact, t2, small-diagonal, ~lindelof-deleted-square]
references:
  - source: pearl-2007-open-problems-ii
    locator: 'Chapter 10, Problem 17, p. 112'
  - source: dow-hart-2012
    locator: 'Introduction'
---
## Statement

Must a [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md) space with a
[small diagonal](../properties/small-diagonal.md) be
[metrizable](../properties/metrizable.md)?

## Equivalent questions

One can ask instead whether the
[deleted square](../properties/lindelof-deleted-square.md) must be
Lindelöf. A Lindelöf deleted square gives
[metrizability of compact subspaces](../theorems/lindelof-deleted-square-compacta.md).
In the other direction, a compact metric space has a
[countable base](../theorems/pseudometrizable-weakly-lindelof-implies-second-countable.md).
This base is a countable network, so
[the deleted square is Lindelöf](../theorems/countable-network-implies-lindelof-deleted-square.md).

The small diagonal hypothesis can also be expressed by requiring
[caliber $\aleph_1$ for $C_p(X,\mathbb R)$](../theorems/cp-caliber-small-diagonal.md).

## Partial answers

Every such space has [countable tightness](../theorems/compact-t2-small-diagonal-imply-countable-tightness.md).
The answer is affirmative for
[Corson compacta](../theorems/corson-compact-small-diagonal-imply-metrizable.md)
and [dyadic compacta](../theorems/dyadic-small-diagonal-imply-metrizable.md).
For all compact Hausdorff spaces an affirmative answer follows from
[either the continuum hypothesis](../theorems/ch-compact-t2-small-diagonal-imply-metrizable.md)
or [the Proper Forcing Axiom](../theorems/pfa-compact-t2-small-diagonal-imply-metrizable.md).
