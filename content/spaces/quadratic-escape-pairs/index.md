---
name: Escaping pairs for quadratic maps
aliases: [quadratic escape locus in parameter and dynamical space]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.QuadraticEscapePairs.nonempty}
lean:
  type: TopologyByExample.QuadraticEscapePairs
  module: TopologyByExample.Spaces.QuadraticGraphs
forms:
  subject: the space of escaping pairs for quadratic maps
---
## Definition

Let $f_c(z)=z^2+c$. The **space of escaping pairs for quadratic maps**
is the subspace
$$
\mathcal E=\{(c,z)\in\mathbb C^2:(f_c^n(z))_{n\ge0}\text{ is unbounded}\}.
$$
For a quadratic, unboundedness implies escape to infinity. Once
$|f_c^n(z)|>\max(2,|c|)$, the modulus grows at least geometrically.

## Description

The space is an [open four-manifold](topological-manifold.md)
and [path connected](path-connected.md). The section at $z=0$
is the [exterior of the Mandelbrot set](../mandelbrot-exterior/index.md).
The section at fixed $c$ is the domain of points escaping under $f_c$.
