---
name: A test for pseudocompactness
order: 5
status: lean
lean: TopologyByExample.ColumnGap.Data.pseudocompactSpace_iff
---
## Statement

The space $Y$ is [pseudocompact](../../../properties/pseudocompact.md)
if and only if every infinite subset of the array meets some column
or some layer increment in infinitely many points.

## Proof

*From the intersection condition to pseudocompactness.* The array points
with the two bottom ordinal points form a [dense set](../values/separable.md).
An infinite subset of this set has infinitely many array points. If
infinitely many lie in column $n$, they belong to the
[compact set $T(n,0)$](columns.md). If infinitely many lie in
$C_s(\alpha)\setminus C_s(0)$, they belong to the
[compact block $K_s(\alpha)$](../../two-sided-gaps/results/patches.md).
Thus the [dense set criterion](../../../theorems/pseudocompact-dense-compact-intersections.md)
applies.

*From pseudocompactness to the intersection condition.* Suppose an infinite
subset $D$ of the array meets each column and each increment in a finite
set. A tail at any $t_n$ misses $D$. At a positive ordinal point, remove
the finitely many points of $D$ in its block $K_s(\alpha)$ to obtain a
neighbourhood missing $D$. All other points outside $D$ are isolated. Thus
$D$ is an infinite closed set of isolated points, and
[a space with such a set is not pseudocompact](../../../theorems/closed-discrete-isolated-not-pseudocompact.md).
$\blacksquare$
