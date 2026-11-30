---
name: The closed extension of a nonempty space is not Hausdorff
kind: transfer
operator: closed-extension
clauses:
  - [~result.t2]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.ClosedExtension.not_t2Space
---
## Statement

If $X$ is nonempty, then $X^+$ is not Hausdorff.

## Proof

Choose a point $x \in X$, which is possible since $X$ is nonempty. Every open set
of $X^+$ containing $x$ is nonempty, so it contains $p$. So $x$ and $p$ have no
disjoint open neighbourhoods. $\blacksquare$

The condition is needed: the closed extension of the empty space is the one-point
space $\{p\}$, which is Hausdorff.
