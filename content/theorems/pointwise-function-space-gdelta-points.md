---
name: $G_\delta$ points for pointwise convergence
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.separable, ~arg2.t2, ~arg2.gdelta-points, result.gdelta-points]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.gdeltaPoints
---
## Statement

If $X$ is [separable](../properties/separable.md) and $Y$ is
[Hausdorff](../properties/t2.md) with [$G_\delta$ points](../properties/gdelta-points.md),
then $C_p(X,Y)$ has $G_\delta$ points.

## Proof

For $f\in C_p(X,Y)$ and a countable dense set $D\subseteq X$,
$$
  \{f\}=\bigcap_{x\in D}\{g\in C_p(X,Y):g(x)=f(x)\}
$$
since $Y$ is Hausdorff. Each set on the right is the inverse image
of a $G_\delta$ singleton under continuous evaluation at $x$.
Thus $\{f\}$ is $G_\delta$. $\blacksquare$
