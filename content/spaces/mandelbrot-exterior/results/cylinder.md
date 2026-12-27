---
name: 'An open cylinder'
status: lean
lean: TopologyByExample.MandelbrotExterior.homeomorph_cylinder
order: 3
---
## Statement

$E$ is homeomorphic to $S^1\times\mathbb R$.

## Proof

A homeomorphism from the cylinder is $(u,t)\mapsto\Phi((1+e^t)u)$.
The inverse takes $\Phi(w)$ to $(w/|w|,\log(|w|-1))$, which is continuous by
the [exterior coordinate theorem](chart.md). $\blacksquare$
