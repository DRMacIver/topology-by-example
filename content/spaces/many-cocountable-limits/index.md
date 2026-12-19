---
name: The real line with many cocountable limits
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ManyLimits.Space
  module: TopologyByExample.Spaces.ManyLimits
forms:
  subject: the real line with many cocountable limits
---
## Definition

For each $S\subseteq\mathbb R$ adjoin a distinct point $p_S$ to
the real line. A set $U$ is open if its trace on $\mathbb R$ is
open in the usual topology and, whenever $U$ contains any $p_S$,
this trace has countable complement. Finite intersections preserve
the two conditions since a finite union of countable sets is
countable. A union containing $p_S$ inherits the second condition
from any member containing $p_S$.

Thus the sets $X_S=\mathbb R\cup\{p_S\}$ form an open cover by
copies of the [real line with a cocountable point](../reals-cocountable-point/index.md).

## Description

The real line makes this space [separable](separable.md), even though
the added points alone [outnumber the continuum](cardinality-at-most-c.md).
Any injective sequence of reals indexed by $\omega_1$ converges to
every $p_S$, since a countable set of indices is bounded in $\omega_1$.
The space is [pseudoradial](pseudoradial.md) and ordinary sequences
have [unique limits](unique-sequential-limits.md).
