---
name: A closed embedding for Lindelöf Čech-complete spaces
kind: general
concerns: {properties: [lindelof, cech-complete, compact, t2]}
status: lean
lean: TopologyByExample.lindelof_cechComplete_iff_closedEmbedding
---
## Statement

A space $Z$ is [Lindelöf](../properties/lindelof.md) and
[Čech complete](../properties/cech-complete.md) if and only if
it is homeomorphic to a closed subspace of
$\mathbb R^{\mathbb N}\times[0,1]^J$ for some set $J$.

## Proof

Embed a Lindelöf Čech-complete $Z$ into a cube $[0,1]^J$ and
take its closure $K$ there. By the
[compactification criterion](cech-complete-cover-criterion.md),
$Z=\bigcap_n U_n$ for open sets $U_n$ in $K$. Choose continuous
$u_n:K\to[0,1]$ vanishing off $U_n$ and strictly positive on $Z$,
using [cozero neighbourhoods](lindelof-cozero-neighbourhood.md).
The embedding
$$
z\longmapsto ((1/u_n(z))_{n\in\mathbb N},z)
$$
has closed image. Indeed, the image consists exactly of the pairs
$(t,z)$ with $z\in K$ and $t_nu_n(z)=1$ for every $n$.

Conversely, $\mathbb R^{\mathbb N}$ is Lindelöf and completely
metrizable. The cube is [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md), so their product is Lindelöf
and [Čech complete](product-cech-complete.md). Closed subspaces
inherit both properties. $\blacksquare$
