---
name: A $G_\delta$-diagonal for pointwise convergence
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.separable, ~arg2.t2, ~arg2.gdelta-diagonal, result.gdelta-diagonal]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.gdeltaDiagonal
---
## Statement

If $X$ is [separable](../properties/separable.md) and $Y$ is
[Hausdorff](../properties/t2.md) with a
[$G_\delta$-diagonal](../properties/gdelta-diagonal.md), then
$C_p(X,Y)$ has a $G_\delta$-diagonal.

## Proof

Take a countable dense set $D\subseteq X$. Since $Y$ is Hausdorff,
two continuous functions agreeing on $D$ are equal. Thus the diagonal
of $C_p(X,Y)$ is the intersection over $x\in D$ of the inverse images
of the diagonal of $Y$ under the continuous maps
$(f,g)\mapsto(f(x),g(x))$. This is a countable intersection of
$G_\delta$ sets. $\blacksquare$
