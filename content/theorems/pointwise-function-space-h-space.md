---
name: Pointwise function spaces inherit H-space structures from the codomain
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg2.h-space, result.h-space]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.admitsHSpaceStructure
---
## Statement

If $Y$ admits an [H-space structure](../properties/h-space.md), then so
does the [pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ for every space $X$.

## Proof

Let $\mu$ be the multiplication on $Y$ and $e$ its unit. Take the constant
map with value $e$ as unit on $C_p(X,Y)$ and define
$$
(fg)(x)=\mu(f(x),g(x)).
$$
The product is a continuous function of $x$ and the constant unit
multiplied by itself is unchanged. For each of the two unit homotopies
$H$ on $Y$, put
$$
\widehat H(t,f)(x)=H(t,f(x)).
$$
Again the right side is continuous in $x$ for fixed $t$ and $f$.
The resulting homotopy deforms multiplication by the constant unit
on the corresponding side to the identity, fixing that unit throughout.

To check continuity of the multiplication and both homotopies into
$C_p(X,Y)$, it suffices to evaluate at each fixed $x$. The formulas
then give continuous maps because evaluation at $x$ is continuous.
$\blacksquare$
