---
name: 'Isometries preserve the centre of a bounded symmetric set'
kind: general
concerns:
  properties: [metrizable, homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.isometry_centre
---
## Statement

Let $K$ be a bounded subset of a real inner product space with
$K=-K$ and $0\in K$. Every distance-preserving map $f:K\to K$
fixes $0$, even when $f$ is not onto.

## Proof

Write $b=f(0)$ and fix $x\in K$. Put $u=f(x)$ and $v=f(-x)$.
Then
$$
\|u-b\|=\|v-b\|=\|x\|,\qquad \|u-v\|=2\|x\|.
$$
The parallelogram identity applied to $u-b$ and $v-b$ gives
$\|u+v-2b\|^2=0$. Applying it again, this time to $u$ and $v$,
gives
$$
\|u\|^2+\|v\|^2=2\|x\|^2+2\|b\|^2.
$$
Set $M=\sup_{z\in K}\|z\|^2$. The left side is at most $2M$.
Taking the supremum over $x$ gives $M+\|b\|^2\le M$ and thus
$b=0$. $\blacksquare$
