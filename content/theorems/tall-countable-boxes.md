---
name: 'A separation criterion using countable prescriptions'
kind: general
concerns:
  properties: [collectionwise-hausdorff]
status: lean
lean: TopologyByExample.FiniteTests.separation_of_intersection
references:
  - source: van-mill-reed-1990-open-problems
    locator: 'Tall, Tall’s Questions, ch. 3, §D, p. 27, Theorem D.1(b)'
    note: 'This formulation isolates the intersection hypothesis needed for the argument.'
---
## Statement

Fix a cardinal $\lambda$. A *box* of cuts of $Y$ prescribes the
membership of countably many elements in a subset of $Y$. Call
a set of cuts *dense in boxes* if every box contains a smaller
box all of whose cuts lie in that set.

Suppose any family of fewer than $\lambda$ sets dense in boxes
has nonempty intersection. If $Y\subseteq X$ admits fewer than
$\lambda$ [basic functions witnessing all cuts](tall-test-matrices.md),
then its points have pairwise disjoint open neighbourhoods.

## Proof

Pass to the [test matrix](tall-test-matrices.md) of the functions.
It suffices to separate all distinct pairs by a single assignment
of finite test sets.

If a test is injective outside a countable set $C$, use that test
and a test reading $C$ at every point. On $C$ include also the
identifying tests of each point and its predecessors in an
[enumeration](../families/finite-tests/results/few-tips.md).
This separates all pairs.

Otherwise, for every test $i$ the set of cuts it fails to read is
dense in boxes. Indeed, beyond any countable prescription choose
two distinct points with equal $i$-labels, and prescribe that they
belong to opposite sides. By the intersection hypothesis some cut
is read by none of the tests, a contradiction. $\blacksquare$
