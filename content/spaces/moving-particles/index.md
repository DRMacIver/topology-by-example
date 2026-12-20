---
name: Configurations of live and frozen particles
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Particles.Space
  module: TopologyByExample.Spaces.Particles
forms:
  subject: the space of live and frozen particles
---
## Definition

A *position* is a Lebesgue measurable function $p:[0,1)\to\mathbb N$,
up to equality almost everywhere. Give positions the metric
$$
d(p,q)=\lambda\{s:p(s)\ne q(s)\},
$$
where $\lambda$ denotes Lebesgue measure. Two positions are *compatible*
if they differ almost everywhere, so their distance is one.

A particle has a position and a real label. A configuration is a set
of particles with pairwise compatible positions, together with a choice
of which particles are *live*. The rest are *frozen*. In particular
the empty configuration $e$ is allowed.

For $0<\varepsilon\le 1/4$ a basic neighbourhood $B(x,\varepsilon)$
consists of the configurations $y$ obtainable from $x$ by the following
operations, with one common bound $0\le r<\varepsilon$.

1. Move each particle a distance at most $r$, maintaining compatibility.
2. Change the labels of finitely many live particles by at most $r$ each.
3. Freeze any number of live particles and add any number of new frozen
   particles at compatible positions.

This gives a matching of all particles of $x$ into $y$. Distinct
particles stay distinct, and the matching is unique since two candidates
for the same particle would be less than one apart. Matchings compose
with bounds adding, since new particles remain frozen and keep their
labels. Thus $x$ belongs to each of its basic neighbourhoods and every
$y$ in one of them has a basic neighbourhood inside it.

## Description

The space is [locally path connected](locally-path-connected.md) and
[path connected](path-connected.md). The [specialization order](results/order.md)
forces every continuous real function to be [constant](strongly-connected.md)
and gives every continuous self-map a [fixed point](fixed-point-property.md).
Using even values for one configuration and odd values for the other makes
the space an [H-space](h-space.md). Nevertheless, changing a single
label and returning through frozen configurations gives a loop
[that cannot be contracted](simply-connected.md).
