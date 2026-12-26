---
name: Cutoffs for a scale partition
order: 14
when: [partitions]
status: lean
lean: TopologyByExample.ColumnGap.Data.bounded_iff_boundingNumber_ne
---
## Statement

If $A_\alpha\cup B_\alpha=R_\alpha$ for all $\alpha>0$, the layer
increments admit a common cutoff if and only if
[the bounding number exceeds $\aleph_1$](../../../axioms/bounding-number-aleph-one.md).

## Proof

*From $\mathfrak b>\aleph_1$ to a common cutoff.* Apply the
[general bound for finite column sections](large-b.md).

*From a common cutoff to $\mathfrak b>\aleph_1$.* Suppose $g$ is a
common cutoff. Increase $g(n)$ if necessary to lie above every point of
$A_0\cup B_0$ in column $n$. This is possible by finiteness of the
sections. The [graph of the enlarged cutoff](obstruction.md) still meets
each increment in a finite set and now misses both initial layers. It
therefore meets each positive region in a finite set.
The [intersection theorem](hitting.md) rules out $\mathfrak b=\aleph_1$.
$\blacksquare$
