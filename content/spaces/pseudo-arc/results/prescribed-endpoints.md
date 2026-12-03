---
name: Prescribing two plane points
status: lean
lean: TopologyByExample.PseudoArcConstruction.exists_continuum_with_endpoints
---
## Statement

For any two distinct points $p, q \in \mathbb{R}^2$, there is a compact
connected subset $K \subseteq \mathbb{R}^2$ containing $p$ and $q$, covered by
finite open chains of arbitrarily small mesh, in which any two intersecting
subcontinua are nested. In particular, $K$ is a nondegenerate, chainable,
hereditarily indecomposable continuum.

## Proof

Identify $\mathbb{R}^2$ with $\mathbb{C}$, so that $(0, 0)$ corresponds to $0$
and $(1, 0)$ to $1$. Since $p \ne q$, the affine map
$$
T(z) = (q - p)z + p
$$
is a Lipschitz homeomorphism of the plane taking $(0, 0)$ to $p$ and $(1, 0)$ to
$q$. Set $K = T(P)$. Because $P$ is [compact](../compact.md) and
[connected](../connected.md) and contains $(0, 0)$ and $(1, 0)$, its
homeomorphic image $K$ is compact and connected and contains $p$ and $q$.

If $A$ and $B$ are intersecting subcontinua of $K$, then $T^{-1}(A)$ and
$T^{-1}(B)$ are intersecting subcontinua of $P$, hence
[nested](hereditarily-indecomposable.md), so $A$ and $B$ are nested. Finally,
let $L > 0$ be a Lipschitz constant for $T$ with respect to the maximum metric
$d$. For any $\varepsilon > 0$, [chainability of $P$](chainable.md) yields a
finite open chain $C$ covering $P$ of mesh less than $\varepsilon/L$, and its
image $T(C)$ is a finite open chain covering $K$ of mesh less than
$\varepsilon$. $\blacksquare$
