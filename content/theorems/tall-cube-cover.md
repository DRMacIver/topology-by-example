---
name: 'A compact cover criterion for the stronger witness problem'
kind: general
concerns:
  properties: [compact, second-countable, normal]
status: lean
lean: TopologyByExample.FiniteTests.strong_iff_cover
references:
  - source: van-mill-reed-1990-open-problems
    locator: 'Tall, Tall’s Questions, ch. 3, §D, p. 27, Question D3'
    note: 'The cube criterion concerns the stronger version of the question.'
---
## Statement

The [stronger obstruction](tall-small-alphabets.md) for the bound
$\lambda$ is equivalent to a cover of the cube $2^{\omega_1}$
by fewer than $\lambda$ compact second countable subspaces.

## Proof

*Sufficiency.* Index the cube by a set $Y$ of size $\aleph_1$.
On a compact second countable piece, every clopen set is a finite
union of elements of a fixed countable base. Number the clopens
by distinct natural numbers. Label each $y\in Y$ by the number
of the clopen subset where the $y$-coordinate equals one.
This test reads every cut represented by a point of the piece.
Apply the [countable alphabet criterion](tall-small-alphabets.md).

*Necessity.* Given the countable-valued tests in that criterion,
take for each $p$ the set of binary functions constant on its
fibres. This is the image of the compact second countable cube
on $p(Y)$ under the continuous injection $u\mapsto u\circ p$.
The map is an embedding by compactness and Hausdorffness.
The pieces cover the cube because every cut is read by some test. $\blacksquare$
