---
name: An ultraconnected factor preserves nontrivial arc connectedness
kind: transfer
operator: product
clauses:
  - [~arg1.ultraconnected, ~arg2.arc-connected, arg2.totally-path-disconnected, result.arc-connected]
status: lean
lean: TopologyByExample.arcConnectedSpace_ultraconnected_prod_of_not_totallyPathDisconnected
lean_proof: |
  fun _ _ ↦ by
    by_cases h : TopologyByExample.TotallyPathDisconnectedSpace Y
    · exact Or.inl h
    · exact Or.inr
        (TopologyByExample.arcConnectedSpace_ultraconnected_prod_of_not_totallyPathDisconnected h)
---
## Statement

If $X$ is [ultraconnected](../properties/ultraconnected.md) and $Y$ is
[arc connected](../properties/arc-connected.md) and
[not totally path disconnected](../properties/totally-path-disconnected.md),
then $X\times Y$ is arc connected.

## Proof

The hypotheses on $Y$ imply that it has at least two points. Consider distinct
endpoints $(x,i)$ and $(y,j)$. If $i\ne j$, choose an injective path from $i$ to
$j$ in $Y$ and any path from $x$ to $y$ in $X$, using
[path connectedness of ultraconnected spaces](ultraconnected-implies-path-connected.md).
Their product is injective because its second coordinate is injective.

If $i=j$, then $x\ne y$. Ultraconnectedness gives a point
$z\in\overline{\{x\}}\cap\overline{\{y\}}$. Choose $w\ne i$ in $Y$ and an
injective path $p$ from $i$ to $w$. Traverse $p$ with first coordinate $x$
until the last point, where the first coordinate is $z$. Then traverse $p$
backwards with first coordinate $y$ except at the initial point, where it is
$z$. Each first-coordinate map is continuous: any open set containing $z$
contains both $x$ and $y$, and the preimages of all other open sets are either
empty or an interval missing the relevant endpoint.

Each product path is injective because its second coordinate is injective.
The two paths meet only at $(z,w)$: away from their shared endpoint their first
coordinates are the distinct points $x$ and $y$, while the second coordinate
equals $w$ only at that endpoint. Their concatenation is therefore an
injective path from $(x,i)$ to $(y,i)$. $\blacksquare$
