---
name: Dispersion point with two kinds of limits
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.MixedLimits
  module: TopologyByExample.Spaces.General.Bundle08
forms:
  subject: the dispersion point space with two kinds of limits
---
## Definition

Take disjoint sets $N$ and $R$ indexed by the natural and real numbers
respectively. Adjoin a point $p$ and four further points $a_0,a_1,b_0,b_1$.
Call the $a_i$ limits of the first kind and the $b_i$ limits of the
second kind.

The points of $N\cup R$ are isolated. A set is open when it meets the
following three requirements.

* If it contains $p$, it contains $N\cup R$.
* If it contains either $a_i$, it contains all but finitely many points of $N$.
* If it contains either $b_i$, it contains all but countably many points of $R$.

These requirements hold for the empty set and the whole space.
Arbitrary unions and finite intersections preserve them, since finite
unions of finite or countable sets remain finite or countable, respectively.

## Description

The point $p$ is a [dispersion point](has-dispersion-point.md).
The two kinds of limits impose [restrictions on continuous self-maps](results/forced-images.md)
which [prevent any H-space structure](h-space.md).
