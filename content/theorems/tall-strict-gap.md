---
name: 'An uncountable separated set from a strict cardinal gap'
kind: general
concerns:
  properties: [normal, collectionwise-hausdorff]
status: lean
lean: TopologyByExample.FiniteTests.no_strong
references:
  - source: van-mill-reed-1990-open-problems
    locator: 'Tall, Tall’s Questions, ch. 3, §D, p. 27, Theorem D.1(c)'
    note: 'The theorem with the same cardinal hypothesis. The proof here counts the cuts read by countable-valued tests.'
---
## Statement

Suppose $\mathfrak c<2^{\aleph_1}$. Let $Y$ be a closed discrete
subspace of size $\aleph_1$ in a normal $T_1$ space. If fewer than
$2^{\aleph_1}$ [basic functions](tall-test-matrices.md) witness
all its cuts, then some uncountable subset of $Y$ is separated.

## Proof

Otherwise the [countable alphabet criterion](tall-small-alphabets.md)
gives $\mu<2^{\aleph_1}$ tests with values in $\mathbb N$ reading
all the cuts. Each test reads at most $\mathfrak c$ cuts, since each
is the inverse image of a subset of $\mathbb N$. Thus at most
$\mu\cdot\mathfrak c<2^{\aleph_1}$ cuts are read. $\blacksquare$
