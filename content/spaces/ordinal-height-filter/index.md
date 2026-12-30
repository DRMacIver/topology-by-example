---
name: An ordinal plank with one point of high character
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.OrdinalHeightFilter.nontrivial, lean_proof: '@Nontrivial.to_nonempty _ TopologyByExample.OrdinalHeightFilter.nontrivial'}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.OrdinalHeightFilter.nontrivial}
lean:
  type: TopologyByExample.OrdinalHeightFilter.Space
  module: TopologyByExample.Spaces.OrdinalHeightFilter
forms:
  subject: the ordinal plank with one point of high character
---
## Definition

Give $D=\mathbb R\times\mathbb N$ the discrete topology, and let
$\alpha D=D\cup\{\infty\}$ be its one-point compactification. The
neighbourhoods of $\infty$ contain all but finitely many points of $D$.

Start with the product of the [countable ordinals](../omega-one/index.md)
$\omega_1$ and $\alpha D$. Keep this product as an open subspace and
adjoin a point $p$ with neighbourhood base
$$
N(b,f)=\{p\}\cup\{(a,(r,n)):b<a<\omega_1,\ n\ge f(r)\},
$$
where $b<\omega_1$ and $f:\mathbb R\to\mathbb N$. These sets have
open traces on the product. Taking the larger ordinal and the
pointwise maximum of the functions gives the intersection of any
two of them.

## Description

Each countable set uses only a bounded part of the ordinal axis,
which gives [ω-boundedness](omega-bounded.md). At $p$ each real
coordinate has its own height threshold. A diagonal argument using
these thresholds forces the [weight above the continuum](weight-at-most-c.md)
although the [number of points is at most the continuum](cardinality-at-most-c.md).
