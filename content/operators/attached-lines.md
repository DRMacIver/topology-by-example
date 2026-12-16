---
name: Attaching a line at every point
arity: 1
lean: TopologyByExample.AttachedLines {arg1}
notation: L({arg1})
phrase: the space with a line attached at every point of {arg1}
---
## Definition

For a space $X$, form $L(X)$ by attaching a copy of the real line at its
origin to each point of $X$. The underlying set is $X\times\mathbb R$.
A subset $U$ is open if and only if both of the following conditions hold.

* The set $\{x\in X:(x,0)\in U\}$ is open in $X$.
* For each $x\in X$, the set $\{t\in\mathbb R:(x,t)\in U\}$ is open in $\mathbb R$.

These tests use inverse images, so they are preserved by arbitrary unions
and finite intersections and hold for the empty set and the whole space.

## Notes

The [zero section](../theorems/attached-lines-zero-section.md) is a
closed copy of $X$. Sliding every point to the origin of its line gives
a [homotopy equivalence](../theorems/attached-lines-homotopy-equivalence.md).
If $X$ is nonempty, connected and $T_1$, then $L(X)$ is a
[cut-point space](../theorems/attached-lines-cut-point-space.md).
