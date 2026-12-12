---
name: Connected quasicomponents in products
kind: transfer
operator: product
conditions:
- arg1.nonempty
- arg2.nonempty
status: lean
rule: iff-all
property: connected-quasicomponents
lean: TopologyByExample.ConnectedQuasicomponents.prod_iff
forward_lean: TopologyByExample.ConnectedQuasicomponents.prod
---
## Statement

The product of two spaces with connected quasicomponents has connected quasicomponents. Conversely, if a nonempty product has connected quasicomponents then so do its factors.

## Proof

The component of $(x,y)$ is the product of the components of $x$ and $y$. Indeed the product of the two components is connected, and the projections of a connected set are connected. Thus two points in distinct components have some coordinate in distinct components. Pull back a clopen separator in that coordinate. Conversely, fix a point in the other factor and restrict a clopen separator in the product to this section. $\blacksquare$
