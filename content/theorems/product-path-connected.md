---
name: A product of two nonempty spaces is path connected iff both factors are
kind: transfer
operator: product
rule: iff-all
property: path-connected
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: instance
status: lean
lean: TopologyByExample.pathPreconnectedSpace_prod_iff
references:
  - {source: willard, locator: "27B"}
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is
[path connected](../properties/path-connected.md) if and only if $X$ and $Y$ are
both path connected.

## Proof

*If $X$ and $Y$ are path connected.* Let $(x, y)$ and $(x', y')$ be points of
$X \times Y$, let $\gamma$ be a path in $X$ from $x$ to $x'$ and $\delta$ a path in
$Y$ from $y$ to $y'$. Then $t \mapsto (\gamma(t), \delta(t))$ is continuous, since
both coordinates are, so it is a path from $(x, y)$ to $(x', y')$.

*If $X \times Y$ is path connected.* Since $Y$ is nonempty, we may choose $y \in Y$. Let $x, x' \in X$. A path in $X \times Y$ from $(x, y)$ to
$(x', y)$, followed by the continuous projection to $X$, is a path from $x$ to
$x'$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$

The hypothesis that both spaces are nonempty is needed for the second direction
only: if $Y$ is empty, then $X \times Y$ is empty, and so path connected, whatever $X$ is.
