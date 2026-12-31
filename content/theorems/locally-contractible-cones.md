---
name: Locally contractible cones
kind: general
concerns: {properties: [locally-contractible, compact, t2]}
status: lean
lean: TopologyByExample.ConeSquare.ConeMap.locallyContractible
---
## Statement

Let $K$ be a nonempty [compact](../properties/compact.md),
[Hausdorff](../properties/t2.md), [locally contractible](../properties/locally-contractible.md)
space. Then its cone $CK=([0,1]\times K)/(\{0\}\times K)$ is locally
contractible.

## Proof

Off the vertex $v$, the cone is homeomorphic to $(0,1]\times K$.
Indeed, the quotient map restricts to a homeomorphism there, since
it is bijective on the saturated open set of points of positive height.
Use the [product theorem](product-locally-contractible.md) for the
interval and $K$, then restrict the basis to that open set.

At $v$ let $s(t,[r,k])=[tr,k]$. This is continuous, since the product
of the interval with the cone quotient map is a continuous surjection
from a compact space to a Hausdorff space and hence a quotient map.
For an open set $W$ containing $v$ put
$$
S=\{x:s(t,x)\in W\text{ for every }t\in[0,1]\}.
$$
It contains $v$ and is contained in $W$. For $x\in S$ the open set
$s^{-1}(W)$ contains $[0,1]\times\{x\}$, so by compactness of the
interval it contains $[0,1]\times V$ for some open neighbourhood $V$
of $x$. Thus $S$ is open. Finally $s(t,s(u,x))=s(tu,x)$, so scaling
stays in $S$ and contracts $S$ to $v$. $\blacksquare$
