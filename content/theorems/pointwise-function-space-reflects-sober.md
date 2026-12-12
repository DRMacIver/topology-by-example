---
name: A sober pointwise function space on a nonempty domain has a sober target
kind: transfer
operator: pointwise-function-space
conditions: [arg1.nonempty]
clauses:
  - [~result.sober, arg2.sober]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.reflectSoberSpace
---
## Statement

If $X$ is nonempty and the
[pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ is [sober](../properties/sober.md), then $Y$ is sober.

## Proof

Fix $x\in X$. The constant-map inclusion $s$ and evaluation $r$ at
$x$ are continuous, and $rs$ is the identity on $Y$. In particular
$Y$ embeds in a T₀ space and is T₀.

Let $A$ be an irreducible closed subset of $Y$. The closure of $s(A)$
is irreducible, so it has a generic point $f$. Applying $r$ to
$\overline{\{f\}}=\overline{s(A)}$ and taking closures gives
$\overline{\{f(x)\}}=A$, since continuity ensures that taking a closure
before applying $r$ does not affect the closure of the image. Thus
$f(x)$ is generic for $A$, and uniqueness follows from T₀. $\blacksquare$
