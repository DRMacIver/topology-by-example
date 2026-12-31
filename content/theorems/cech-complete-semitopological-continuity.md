---
name: 'Čech-complete semitopological groups are topological groups'
kind: general
concerns:
  properties: [cech-complete, admits-topological-group-structure]
status: lean
lean: TopologyByExample.Alpha.SemitopologicalGroups.topological_of_cech
---
## Statement

A [Čech-complete](../properties/cech-complete.md) group with separately
continuous multiplication is a topological group.

## Proof

Use the neighbourhoods $U_n(x)$ from the neighbourhood cover criterion
for Čech completeness. If a sequence eventually belongs to some
$U_n(x_n)$ for each $n$, the image of any free ultrafilter on
$\mathbb N$ along the sequence contains every $U_n(x_n)$.
It therefore converges and its limit is a cluster point of the sequence.
Take the whole group as the dense set in the
[continuity theorem for neighbourhood covers](cluster-covers-semitopological-continuity.md).
$\blacksquare$
