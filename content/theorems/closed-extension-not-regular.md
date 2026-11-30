---
name: The closed extension of a nonempty space is not regular
kind: transfer
operator: closed-extension
clauses:
  - [~result.regular]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.ClosedExtension.not_regularSpace
---
## Statement

If $X$ is nonempty, then $X^+$ is not [regular](../properties/regular.md).

## Proof

The set $X$ is closed in $X^+$, since its complement $\{p\}$ is open, and
$p \notin X$. Every open set containing $X$ is nonempty, since $X$ is, so it
contains $p$. So $p$ and $X$ have no disjoint open neighbourhoods. $\blacksquare$

The condition is needed: the closed extension of the empty space is the one-point
space $\{p\}$, which is regular.
