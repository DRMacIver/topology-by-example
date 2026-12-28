---
name: 'Only finitely many large bounded Fatou components'
status: lean
lean: TopologyByExample.finite_large_fatou_components
order: 16
when: [locally-connected]
---
## Statement

If $J_c$ is locally connected, for each $\varepsilon>0$ there are
only finitely many components of $\operatorname{int}K_c$ of diameter
at least $\varepsilon$.

## Proof

The [escaping case](../../quadratic-julia-sets/results/cantor.md)
has empty interior. Otherwise $K_c$ is a [continuum](connectedness.md)
with [connected exterior](../../quadratic-julia-sets/results/connectedness.md).
Local connectedness [passes from $J_c$ to $K_c$](local-connectedness.md).
The [diameter bound for interior components](../../../theorems/null-interior-components.md)
applies. $\blacksquare$
