---
name: 'Entire sections of the filled Julia graph'
status: lean
lean: TopologyByExample.fillsJordanCurves_preimage_quadraticFilledJuliaGraph
order: 33
---
## Statement

For arbitrary entire functions $p,a$ the preimage
$$
 \{t\in\mathbb C:a(t)\in K_{p(t)}\}
$$
of the [filled Julia graph](../../../spaces/filled-quadratic-julia-graph/index.md)
under $t\mapsto(p(t),a(t))$ contains every Jordan disc whose
boundary it contains.

## Proof

This is the degree-two case of the
[entire section theorem](../../../theorems/unicritical-sections.md).
For each parameter the orbit starts at $a(t)$ and the escape bound
$\max(2,|p(t)|)$ varies continuously with $t$. $\blacksquare$
