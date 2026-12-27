---
name: Lefschetz numbers of projective-space self-maps
status: lean
lean: TopologyByExample.BlowUp.CP.number
order: 4
---
## Statement

For a continuous self-map $f$ of $\mathbb{CP}^n$ let $t$ denote its
trace on second rational homology. Then
$$
L(f)=\sum_{k=0}^n t^k.
$$

## Proof

The map acts as the identity in degree zero by
[path connectedness](../values/connected.md). Only the
[positive even degrees through $2n$](homology.md) can contribute
further terms. Their [traces](traces.md) contribute with positive
sign. $\blacksquare$
