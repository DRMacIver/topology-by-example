---
name: Open Fσ subsets of normal spaces are cozero sets
kind: general
concerns: {properties: [normal, cozero-complemented]}
status: lean
lean: TopologyByExample.ColourGraph.cozero_of_open
---
## Statement

An open [$F_\sigma$ subset](../glossary/g-delta-and-f-sigma-sets.md) of a
[normal](../properties/normal.md) space is a
[cozero set](../glossary/zero-and-cozero-sets.md).

## Proof

Write the open set as a union of closed sets $F_n$. By Urysohn's
lemma take a continuous real function $f_n$ equal to 1 on $F_n$
and 0 outside the given open set. The map into $\mathbb R^{\mathbb N}$
with coordinates $f_n$ is continuous. Its distance from the zero
sequence in a compatible metric is nonzero exactly on the given
open set. $\blacksquare$
