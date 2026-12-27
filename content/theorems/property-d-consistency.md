---
name: 'Two consistent hypotheses for property D and pseudonormality'
kind: general
status: lean
lean: TopologyByExample.Forcing.PropertyDCohen.cases
references:
  - source: van-douwen-wage-1979-small-subsets
    locator: 'Example 1.2, p. 104, and Lemma 3.2, p. 106'
    note: 'The paper gives an example under P(c) and compares the existence questions. The dominating list and countable tests here give separate arguments.'
  - source: dow-2005-property-d-pseudonormality
    locator: 'Theorem 1, p. 370'
    note: 'The negative side, in the same Cohen extension, by a different argument.'
---
## Statement

The following two hypotheses each hold in some countable transitive
model of ZFC and give opposite conclusions.

* If [$\mathfrak d=\aleph_1$](../axioms/dominating-number-aleph-one.md),
  there is a first countable regular $T_1$ space with
  [property D](property-d-pseudonormality.md) that is not pseudonormal.
* Under the [countable test principle](cohen-countable-tests.md)
  there is no such space.

## Proof

*At $\mathfrak d=\aleph_1$.* Take the [column sequence construction
from a dominating list](column-sequence-domination.md). It is
[first countable](../families/column-sequences/values/first-countable.md)
and [regular Hausdorff](../families/column-sequences/values/moore-space.md).
The [finite selections](../families/column-sequences/results/property-d.md)
give property D, while the [unbounded heights](../families/column-sequences/results/pseudonormality.md)
prevent pseudonormality. The hypothesis holds in a
[constructible model](four-universes-cichon-separation.md) by
[CH](ch-implies-dominating-number-aleph-one.md).

*Under the countable test principle.* Apply the
[discrete test for pseudonormality](property-d-pseudonormality.md).
A [Cohen extension](countable-tests-consistency.md) supplies a
model of this principle. $\blacksquare$
