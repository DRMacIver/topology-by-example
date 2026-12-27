---
name: 'The splitting number and sequential compactness'
status: lean
lean: TopologyByExample.SplitPower.SplitSet.seq_iff
order: 23
---
## Statement

The power $X^I$ is
[sequentially compact](../../../properties/sequentially-compact.md)
if and only if $|I|<\mathfrak s$, the
[splitting number](../../../axioms/splitting-number-aleph-one.md).

## Proof

*Below the splitting number.* Given a sequence in the power,
first read the base digits in all coordinates. This gives a
sequence in the binary cube on $I\times\mathbb N$. Since
$\mathfrak s$ is uncountable, this cube is
[sequentially compact](../../../theorems/cantor-cube-splitting-number.md).
Pass to a subsequence on which the bases converge to $x_i\in C$
for every $i$.

Now read one more bit in each coordinate $i$. If $x_i\in Y$,
read the split bit at $x_i$. Otherwise use a constant bit.
Apply the same criterion to the cube on $I$. A further
subsequence makes each of these bits eventually constant.
In coordinate $i$ take the point over $x_i$ with the indicated
side if it is split. The [neighbourhood base](../values/first-countable.md)
gives convergence to this tuple.

*Necessity.* Fix $y\in Y$. Any sequence in $\{0,1\}^I$ can be
encoded by the two points $y^-,y^+$ in each coordinate. A
convergent subsequence in $X^I$ gives one in the binary cube by
reading the continuous split bits at $y$. The
[Cantor cube criterion](../../../theorems/cantor-cube-splitting-number.md)
gives $|I|<\mathfrak s$. $\blacksquare$
