---
name: Rational cofinite mapping torus
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CofiniteTorus.Rational
  module: TopologyByExample.Spaces.CofiniteTorus.Example
forms:
  subject: the rational cofinite mapping torus
---
## Definition

Let $C=\mathbb N\cup\{a,b\}$ have the
[cofinite topology](../../properties/has-cofinite-topology.md),
where $a,b$ are two extra points. In the product
$\mathbb Q\times C$ identify
$$
(x,b)\sim(x/2,a)\qquad(x\in\mathbb Q)
$$
and give the resulting set the quotient topology. Write $q$ for
the quotient map, $v_x=q(x,a)$ for the vertices and
$L_x=q(\{x\}\times C)$ for the vertical sections. This is the
[cofinite mapping torus](../../theorems/cofinite-mapping-torus.md)
of halving.

## Description

Every vertical section is a continuous image of $C$ and hence
[hyperconnected](../../properties/hyperconnected.md). Adjacent sections
share a vertex, and the orbit of any label under halving
converges to zero. Thus every continuous map to a Hausdorff
space is [constant](results/hausdorff-images.md).

The torus is [countable](countable.md), [$T_1$](t1.md),
[second countable](second-countable.md),
[paracompact](paracompact.md) and
[nowhere locally compact](nowhere-locally-compact.md).
Every nonempty [finite deletion](results/finite-deletions.md)
preserves strong connectedness but destroys countable
paracompactness. Among nonempty [compact deletions](results/compact-deletions.md)
there is just one exception, the full vertical section at zero.
In particular, [deleting only the vertex at zero](../punctured-cofinite-torus/index.md)
has a different effect from deleting that entire section.
