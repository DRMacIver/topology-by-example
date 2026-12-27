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

Write $z_i=f_c^i(z)$ and $p_i=z_i+z_{i+1}$.
Three successive orbit terms give a map to the space of ordered triples
with a [section up to homotopy](results/triples.md). This is sharp
[at four points](results/four-points.md). The fundamental group is
[countably infinite](results/countable.md) and maps onto
[arbitrarily large finite products of free groups of rank two](results/free-quotients.md).
The first two positive Betti numbers are [countably infinite](results/ranks.md).
All [higher Betti numbers vanish](results/higher.md).
