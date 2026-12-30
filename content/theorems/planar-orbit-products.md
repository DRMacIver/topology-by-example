---
name: 'An orbit with no contracting initial product of local Lipschitz constants'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property, locally-connected]
status: lean
lean: TopologyByExample.PlanarLipschitz.orbit_products
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement and let
$f:K\to K$ be continuous and fixed-point-free. There are $x\in K$ and $b>0$
with both of the following properties, writing $x_i=f^i(x)$.

- For every $i\ge0$ the relative ball $K\cap B(x_i,b)$ contains
  no connected neighbourhood of $x_i$ in $K$.
- For any $m\ge1$, if for each $i<m$ the restriction of $f$ to
  some relative neighbourhood of $x_i$ is $L_i$-Lipschitz, then
  $\prod_{i<m}L_i\ge1$.

## Proof

*Long sequences at vanishing scales.* Take $a,R_0$ from the
[displacement estimate](planar-displacement-scale.md) and fix
$0<R\le R_0$. Given $m$, choose positive numbers
$s_0,\ldots,s_m$ backwards starting at $s_m=R$. At each step
use uniform continuity to choose $s_i\le s_{i+1}/2$ so that
$|u-v|<4s_i$ in $K$ implies $|f(u)-f(v)|\le s_{i+1}$.

Use [successive detours](planar-escaping-detours.md) with initial
radius $s_0$, upper threshold $R$ and $1<\alpha\le2$.
By induction $t_i\le s_i$ as long as $i\le m$ and that step is
reached. Indeed the pair at step $i$ has distance less than
$2t_i$ and the next radius is at most the distance of the images.
Consequently the final radius above
$R$ must occur after position $m$.

*The limiting orbit.* For $j\ge1$ take $m=j$,
$R=\min(R_0,1/j)$ and $\alpha_j=1+1/j$. Write $X_{j,i},Y_{j,i}$
and $t_{j,i}$ for the centres, partners and radii. Pass to a
subsequence for which $X_{j,0}\to x\in K$. For each fixed $i$
we have $X_{j,i},Y_{j,i}\to x_i$ by induction. The two are within
$2t_{j,i}\to0$ of each other, and the next centre is one of
their images.

Put $b=R_0$. A connected neighbourhood inside $B(x_i,b)$ would
contain both inputs eventually and have connected image of diameter
at most $a$, with every pair of image points at distance strictly
below $a$ by the displacement estimate. Such an image would join
the blocked pair inside a single component of the open thickening
intersected with the $a$-ball about the first image. This component
is path connected, a contradiction.

*Products.* For any finite list of the stated bounds, both inputs
eventually lie in each corresponding neighbourhood. Thus for
large $j$ and all $i<m$,
$$
 t_{j,i+1}\le \alpha_j L_i t_{j,i}.
$$
Since $t_{j,m}\ge t_{j,0}>0$, multiplication gives
$1\le\alpha_j^m\prod_{i<m}L_i$. Let $j$ tend to infinity.
$\blacksquare$
