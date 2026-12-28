---
name: Closure of the quadratic Julia graph
aliases: [frontier of the filled quadratic Julia graph]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.JuliaGraphClosure.nonempty}
lean:
  type: TopologyByExample.JuliaGraphClosure
  module: TopologyByExample.Spaces.Mandelbrot.GraphSpaces
forms:
  subject: the closure of the quadratic Julia graph
---
## Definition

Write $f_c(z)=z^2+c$, put $K_c=\{z\in\mathbb C:(f_c^n(z))_{n\ge0}\text{ is bounded}\}$
and let $J_c=\partial K_c$. The **closure of the quadratic Julia graph**
is the closure in $\mathbb C^2$ of
$$
\mathcal J=\{(c,z):z\in J_c\},
$$
with its subspace topology.

## Description

It is the [frontier](results/frontier.md) of the graph of the filled
Julia sets. Its [fibre](results/fibres.md) over $c$ is $K_c$ on the
Mandelbrot boundary and $J_c$ everywhere else. Taking the closure
gives [local compactness](locally-compact.md) and preserves
[connectedness](connected.md). The Cantor fibres over the exterior
still obstruct [local connectedness](locally-connected.md).
The path component through $(-2,0)$ contains a
[dense open subset](results/dense-component.md).
