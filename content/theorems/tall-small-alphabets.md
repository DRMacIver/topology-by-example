---
name: 'No uncountable separated subfamily'
kind: general
concerns:
  properties: [normal, collectionwise-hausdorff]
status: lean
lean: TopologyByExample.FiniteTests.strong_iff
references:
  - source: van-mill-reed-1990-open-problems
    locator: 'Tall, Tall’s Questions, ch. 3, §D, p. 27, Question D3'
    note: 'The parenthetical question asks for every uncountable subfamily to fail separation.'
---
## Statement

For any cardinal $\lambda$, the following are equivalent.

* A normal $T_1$ space contains a closed discrete $Y$ of size
  $\aleph_1$ with all cuts [witnessed](tall-test-matrices.md)
  by fewer than $\lambda$ basic functions and no uncountable
  separated subset.
* On a set of size $\aleph_1$, fewer than $\lambda$ functions
  into $\mathbb N$ suffice to read all cuts. Each cut must be
  a union of fibres of one of the functions.

## Proof

*From the functions to the space.* The functions identify each tip
by the singleton cut. Use the [finite test construction](tall-test-matrices.md).
Its countable alphabet rules out
[uncountable separated subfamilies](../families/finite-tests/results/small-columns.md).

*From the space to the functions.* Use the labels $p_f$ of the
[matrix reduction](tall-test-matrices.md). For a fixed $f$, choose
one point per realised label. Distinct labels give disjoint
$f$-neighbourhoods, so the chosen set is countable. Number its
labels by distinct natural numbers. $\blacksquare$
