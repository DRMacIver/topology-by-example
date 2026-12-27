---
name: 'Cellularity'
order: 19
status: lean
lean: TopologyByExample.OrdinalTail.cellularity_eq
---
## Statement

The cellularity of $G$ is $\aleph_1$.

## Proof

The [dense union bound](selection.md) applies to every pairwise
disjoint family of nonempty open sets. No member can be omitted
from a subfamily with dense union in their union.

For the reverse inequality, enumerate $\aleph_1$ distinct
nonmaximal coordinates as $(i_\alpha)_{\alpha<\omega_1}$. The
condition that $i_\alpha$ be the first in this list with value
one is open, since all earlier coordinates form a countable
set. It is realised by the [singleton](size.md) $\{i_\alpha\}$.
These conditions are pairwise disjoint. $\blacksquare$
