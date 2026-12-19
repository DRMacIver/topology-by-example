---
name: "A disjoint sum of two spaces with two points each is not connected"
kind: transfer
operator: sum
clauses:
- - arg1.subsingleton
  - arg2.subsingleton
  - ~result.connected
status: lean
lean: TopologyByExample.subsingleton_or_subsingleton_of_preconnectedSpace_sum
---
## Statement

If neither $X$ nor $Y$ is a [subsingleton](../properties/subsingleton.md), then $X \sqcup Y$ is not
[connected](../properties/connected.md).

## Proof

Both summands are nonempty, and they are disjoint open subsets of $X \sqcup Y$ covering it. $\blacksquare$
