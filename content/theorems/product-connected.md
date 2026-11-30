---
name: A product of two nonempty spaces is connected iff both factors are
kind: transfer
operator: product
rule: iff-all
property: connected
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: instance
status: lean
lean: TopologyByExample.preconnectedSpace_prod_iff
references:
  - {source: willard, locator: "26.10"}
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is
[connected](../properties/connected.md) if and only if $X$ and $Y$ are both
connected.

## Proof

*If $X$ and $Y$ are connected.* Fix $(x_0, y_0) \in X \times Y$. For a point
$(x, y)$, the sets $X \times \{y_0\}$ and $\{x\} \times Y$ are connected, being
homeomorphic to $X$ and to $Y$, and they share the point $(x, y_0)$; so their union
$T_{x, y}$ is connected. Every $T_{x, y}$ contains $(x_0, y_0)$, so their union,
which is $X \times Y$, is connected, since a union of connected sets with a common
point is connected.

*If $X \times Y$ is connected.* The projection $X \times Y \to X$ is continuous,
and it is surjective because $Y$ is nonempty. A continuous image of a connected
space is connected, so $X$ is connected. Exchanging the roles of $X$ and $Y$
gives the same for $Y$. $\blacksquare$

The hypothesis that both spaces are nonempty is needed for the second direction
only: if $Y$ is empty, then $X \times Y$ is empty, and so connected, whatever $X$ is.
