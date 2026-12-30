---
name: 'A logarithmic lower bound on successive detours of a Lipschitz map'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property, path-connected]
status: lean
lean: TopologyByExample.PlanarLipschitz.logarithmic_detours
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement and let
$f:K\to K$ be
$L$-Lipschitz and fixed-point-free. Put $a=\min_{x\in K}|x-f(x)|/8$.
For every $q>\max(1,L)$ there are $R_0>0$ and $\alpha>1$ with
$\alpha L<q$ which work for every $0<r\le R\le R_0$.

There are [successive blocked image pairs](planar-escaping-detours.md)
with $t_0=r$ and $r\le t_i\le R$ for $i<n$, such that
$$
 |x_i-y_i|<2t_i,\qquad
 x_{i+1}\in\{f(x_i),f(y_i)\},\qquad
 t_{i+1}=\frac{\alpha}{2}|f(x_i)-f(y_i)|\le q t_i.
$$
Neither open $a$-ball about an image admits an
[$r$-chain in $K$](planar-blocked-chains.md) joining the two images.
The final radius and the number of steps satisfy
$$
 R<t_n\le q^n r,\qquad n>\frac{\log(R/r)}{\log q}.
$$

## Proof

Take $R_0$ from the [displacement estimate](planar-displacement-scale.md)
and choose $1<\alpha<q/\max(1,L)$. The
[successive detours theorem](planar-escaping-detours.md) gives the
pairs with terminal radius greater than $R$. At each step
$$
 t_{i+1}\le\frac{\alpha L}{2}|x_i-y_i|
             \le\alpha L t_i\le q t_i.
$$
Iteration gives the upper bound on $t_n$, and taking logarithms
gives the strict lower bound on $n$. $\blacksquare$
