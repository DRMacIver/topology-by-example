---
name: The open extension of a nonempty space is not regular
kind: transfer
operator: open-extension
clauses:
  - [~result.regular]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.OpenExtension.not_regularSpace
---
## Statement

If $X$ is nonempty, then $X^{\triangledown}$ is not [regular](../properties/regular.md).

## Proof

Choose $x \in X$, which is possible since $X$ is nonempty. The set $\{p\}$ is closed, since its complement $X$ is open, and it does not contain $x$. Every open set containing $p$ is $X^{\triangledown}$, which contains $x$; so $x$ and $\{p\}$ have no disjoint neighbourhoods.

The condition is needed: the open extension of the empty space is a single point, which is regular. $\blacksquare$
