---
name: Countable cofinite layer extension
arity: 1
lean: TopologyByExample.CofiniteLayer {arg1} ℕ
notation: 'L_\omega({arg1})'
phrase: the countable cofinite layer extension of {arg1}
---
## Definition

Adjoin to $X$ a disjoint countably infinite set $D$. In the
**countable cofinite layer extension** $L_\omega(X)=X\cup D$,
a nonempty set $U$ is open precisely when $U\cap X$ is open in $X$
and $D\setminus U$ is finite.

This defines a topology. Traces on $X$ commute with unions and
intersections, and the set of points of $D$ omitted by a finite
intersection is the union of the corresponding exceptional sets.
For a nonempty union, it suffices to consider the exceptions for
one nonempty member.

The layer $D$ is open and dense with its cofinite topology, and
each of its points is closed in the extension. The complement $X$
is a closed copy of the original space, since each open set $V$ of
$X$ is the trace of $V\cup D$.

## Notes

The [cofinite layer extension](cofinite-layer.md) uses the same
construction with $|D|=\mathfrak c$. With a countable layer the
extension [preserves the Q-space and $\Delta$ properties](../theorems/countable-cofinite-layer-q-delta.md).
