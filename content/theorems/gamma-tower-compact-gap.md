---
name: 'Preserving countable compactness and failure of complete normality'
kind: general
concerns:
  properties: [countably-compact, normal, completely-normal]
axioms: [uncountable-q-set]
status: lean
lean: TopologyByExample.GammaTowers.stretch_obstruction
---
## Statement

Suppose [an uncountable $Q$-set exists](../axioms/uncountable-q-set.md).
If there is a countably compact
[$\gamma\mathbb N$-space](../families/gamma-towers/index.md)
which fails complete normality, then there is such a space with
a normal successor subspace.

## Proof

Choose [branches from the $Q$-set](gamma-tower-branches.md)
and [stretch](../families/gamma-towers/results/stretch.md)
the given chain. This makes the
[successor subspace normal](../families/gamma-towers/results/stretch-normal.md).
The new chain [remains hitting](../families/gamma-towers/results/stretch-hitting.md)
and hence its space is [countably compact](../families/gamma-towers/results/countably-compact.md).
Complete normality would [pass to the original space](../families/gamma-towers/results/stretch-separation.md),
contrary to assumption. $\blacksquare$
