---
name: Non-homogeneity and non-CDH of products of totally disconnected and connected non-homogeneous spaces
kind: transfer
operator: product
clauses:
- - ~arg1.totally-disconnected
  - ~arg2.connected
  - arg2.homogeneous
  - ~result.homogeneous
- - ~arg1.connected
  - arg1.homogeneous
  - ~arg2.totally-disconnected
  - ~result.homogeneous
- - ~arg1.totally-disconnected
  - ~arg1.separable
  - ~arg2.connected
  - ~arg2.second-countable
  - arg2.homogeneous
  - ~result.countable-dense-homogeneous
- - ~arg1.connected
  - ~arg1.second-countable
  - arg1.homogeneous
  - ~arg2.totally-disconnected
  - ~arg2.separable
  - ~result.countable-dense-homogeneous
conditions:
- arg1.nonempty
- arg2.nonempty
status: lean
lean: TopologyByExample.PolishSpaces.prod_not_homogeneous_of_td_connected_not_homogeneous
lean_proof: ⟨fun h1 h2 h3 ↦ by let := h1; let := h2; exact by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_homogeneous_of_td_connected_not_homogeneous hY h3, fun h1 h2 h3 ↦ by let := h1; let := h2; exact by_contra fun hX ↦ TopologyByExample.PolishSpaces.prod_not_homogeneous_of_connected_not_homogeneous_td hX h3, fun h1 h2 h3 h4 h5 ↦ by let := h1; let := h2; let := h3; let := h4; exact by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_cdh_of_td_connected_not_homogeneous hY h5, fun h1 h2 h3 h4 h5 ↦ by let := h1; let := h2; let := h3; let := h4; exact by_contra fun hX ↦ TopologyByExample.PolishSpaces.prod_not_cdh_of_connected_not_homogeneous_td hX h5⟩
---
## Statement

If $X$ and $Y$ are nonempty with one factor [totally disconnected](../properties/totally-disconnected.md) and the other [connected](../properties/connected.md) and not [homogeneous](../properties/homogeneous.md), then $X \times Y$ is not homogeneous; if moreover the totally disconnected factor is [separable](../properties/separable.md) and the connected factor is [second-countable](../properties/second-countable.md), then $X \times Y$ is not [countable dense homogeneous](../properties/countable-dense-homogeneous.md).

## Proof

The connected components of $X \times Y$ are the fibres over the totally disconnected factor, so every autohomeomorphism of $X \times Y$ restricts to homeomorphisms between fibres. If $X \times Y$ were countable dense homogeneous, every autohomeomorphism orbit in the connected factor would have nonempty interior and hence be clopen, forcing homogeneity. $\blacksquare$
