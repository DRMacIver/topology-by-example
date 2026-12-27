---
name: 'An obstruction to embeddings in P-groups'
order: 26
status: lean
lean: TopologyByExample.RankedSigma.not_inject
---
## Statement

None of $X_c,X_s,X_f,X_\sigma$ admits a continuous injection
into a Hausdorff $\mathbb R$-factorizable topological P-group.

## Proof

Any such group is
[$\omega$-narrow](../../../theorems/real-factorization-narrow.md).
The spaces are [strongly Choquet](../values/strongly-choquet.md),
so a continuous injection would make the domain
[scattered](../../../theorems/strong-choquet-narrow-p-scattered.md).
Yet each space contains the empty support and
[has no isolated point](../values/crowded.md). In particular
even $X_c$ with one tag gives a regular Hausdorff P-space with
no closed embedding into such a group. $\blacksquare$
