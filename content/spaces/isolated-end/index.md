---
name: Countable ordinals with an endpoint approached through isolated ordinals
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.IsolatedEnd
  module: TopologyByExample.Spaces.General.Bundle07
forms:
  subject: the countable ordinals with an endpoint approached through isolated ordinals
---
## Definition

Start with the [countable ordinals](../omega-one/index.md) in their
order topology. Add a point $p$. A set is open if its trace on
$\omega_1$ is open and, whenever it contains $p$, it contains every
isolated ordinal above some countable ordinal. A finite intersection
uses the largest of the bounds, and a union containing $p$ can use the
bound from any member containing $p$.

## Description

The point $p$ is not isolated, but becomes isolated in every compact
subspace containing it. This gives a [Hausdorff](t2.md)
[$\omega$-bounded](omega-bounded.md) and
[sequentially compact](sequentially-compact.md) space that
[fails to be a $k_1$-space](k1-space.md).
