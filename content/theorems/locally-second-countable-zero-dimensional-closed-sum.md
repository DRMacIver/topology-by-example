---
name: Zero-dimensional closed sums in locally second-countable spaces
kind: general
concerns: {properties: [regular, t1, locally-second-countable, zero-dimensional]}
status: lean
lean: TopologyByExample.ChartDimension.zero_of_closed_union
---
## Statement

Let $X$ be [locally second countable](../properties/locally-second-countable.md),
[regular](../properties/regular.md) and [$T_1$](../properties/t1.md).
If $X$ is a countable union of closed
[zero-dimensional](../properties/zero-dimensional.md) subspaces,
then $X$ is zero-dimensional.

## Proof

Fix a point and an open neighbourhood. Choose a closed second-countable
neighbourhood $K$ of the point inside the given one. The traces on
$K$ of the closed pieces give a countable closed cover by Lindelöf
zero-dimensional spaces. These have covering dimension at most zero
since countable clopen refinements can be disjointified.

The space $K$ is regular and Lindelöf, hence normal. The
[countable closed sum theorem](covering-dimension-countable-closed-sum.md)
gives $\dim K\le 0$, so $K$ is
[ultranormal](ultranormal-iff-covering-dimension-zero.md).
Choose a relatively clopen set containing the point and lying inside
the interior of $K$. It is closed in $X$ by closedness of $K$, and
open in $X$ since it lies in the interior of $K$. $\blacksquare$
