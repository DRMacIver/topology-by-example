---
name: 'Separation by at most ℵ₁ normality witnesses'
kind: general
concerns:
  properties: [collectionwise-hausdorff]
status: lean
lean: TopologyByExample.FiniteTests.separation_of_small
references:
  - source: van-mill-reed-1990-open-problems
    locator: 'Tall, Tall’s Questions, ch. 3, §D, p. 27, Theorem D.1(a)'
    note: 'The argument does not require the cardinality restriction on the discrete set.'
---
## Statement

Let $Y$ be a subspace of $X$. If at most $\aleph_1$
[basic functions](tall-test-matrices.md) witness all its cuts,
then the points of $Y$ have pairwise disjoint open neighbourhoods.

## Proof

Apply the [countable box criterion](tall-countable-boxes.md)
with $\lambda=\aleph_2$. To verify its hypothesis, enumerate the
given sets of cuts in $\omega_1$ steps with repetitions, treating
the empty family separately. At each stage unite all previous
prescriptions. They agree by construction and their union is
countable. Extend the prescription to a box contained in the
next set. After the recursion take the union of all the positive
prescriptions. This cut belongs to every chosen box. $\blacksquare$
