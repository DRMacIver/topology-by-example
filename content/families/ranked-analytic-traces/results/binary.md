---
name: 'Two grades isolating a branch'
order: 34
status: lean
lean: TopologyByExample.RankedTrace.binary_profile
---
## Statement

Give the constantly zero branch grade $0$ and all other branches
grade $1$. The trace is hereditarily separable and hereditarily
Lindelöf, and is noncompact.

## Proof

The [least grade](least.md) and [greatest grade](greatest.md)
arguments apply. The zero branch becomes isolated, though in Cantor
space the branches with a single one in successively later positions
converge to it. The continuous bijection onto Cantor space is therefore
not a homeomorphism, ruling out compactness. $\blacksquare$
