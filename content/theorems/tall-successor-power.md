---
name: 'The successor case of the normality witness problem'
kind: general
concerns:
  properties: [normal, collectionwise-hausdorff]
status: lean
lean: TopologyByExample.FiniteTests.no_obstruction
references:
  - source: van-mill-reed-1990-open-problems
    locator: 'Tall, Tall’s Questions, ch. 3, §D, p. 27, Theorem D.1(a) and Question D3'
    note: 'This gives the negative consistency direction. It leaves the existence of a counterexample under other cardinal arithmetic unresolved.'
---
## Statement

Suppose $2^{\aleph_1}=\aleph_2$, as under the
[generalised continuum hypothesis](../axioms/gch.md).
In a normal $T_1$ space, every closed discrete set of size
$\aleph_1$ whose cuts are all [witnessed](tall-test-matrices.md)
by fewer than $2^{\aleph_1}$ basic functions is separated.

## Proof

The bound on the number of functions reduces to $\aleph_1$.
Apply the [small witness theorem](tall-small-witnesses.md). $\blacksquare$
