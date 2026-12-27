---
name: 'Exact selections on individual slices'
order: 11
status: lean
lean: TopologyByExample.TwinPatches.split_selection
---
## Statement

The label-preserving system has exact selections on each slice.

## Proof

For $A_n\subseteq C\times\{b\}$ with uncountably many common
projected limits, take the same [doubled rows](doubling.md).
On side $b$ the branch uses the entries in rows $2n+b$.
The [change of labels](recolour.md) leaves those particular children
unchanged. Their codes lie in the shrinking blocks, so the sequence
converges in the new parent patch as required. $\blacksquare$
