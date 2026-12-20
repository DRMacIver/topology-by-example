---
name: Changing the domain by a homeomorphism
kind: general
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.congr_domain
concerns:
  operators: [pointwise-function-space]
---
## Statement

If $X$ and $Z$ are homeomorphic, so are the
[pointwise function spaces](../operators/pointwise-function-space.md)
$C_p(Z,Y)$ and $C_p(X,Y)$ for every space $Y$.

## Proof

For a homeomorphism $e\colon X\to Z$, pullback sends $f$ to $f\circ e$.
Evaluation of the pullback at $x$ is evaluation of $f$ at $e(x)$.
Thus pullback is continuous in the pointwise topology. Pullback along
$e^{-1}$ gives a continuous inverse by the same argument. $\blacksquare$
