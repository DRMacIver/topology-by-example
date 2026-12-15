---
name: 'Clopen separation of points in a strongly zero-dimensional space'
kind: implication
hypotheses: [functionally-hausdorff, strongly-zero-dimensional]
conclusion: totally-separated
status: lean
lean: TopologyByExample.StronglyZeroDimensionalSpace.totallySeparated
---
## Statement

A [functionally Hausdorff](../properties/functionally-hausdorff.md)
[strongly zero-dimensional](../properties/strongly-zero-dimensional.md)
space is [totally separated](../properties/totally-separated.md).

## Proof

For distinct points $x,y$ choose a continuous real-valued function
$f$ with $f(x)\ne f(y)$. The zero sets of $f-f(x)$ and $f-f(y)$ are
disjoint, so a clopen set separates them and thus separates $x$ from $y$. $\blacksquare$
