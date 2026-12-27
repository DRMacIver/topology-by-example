---
name: 'An obstruction to embeddings in P-groups'
order: 26
status: lean
lean: TopologyByExample.RankedSigma.not_inject
references:
  - source: arhangelskii-tkachenko-2008-topological-groups
    locator: 'Open Problem 8.6.2, p. 561'
    note: 'The question whether every regular P-space is homeomorphic to a closed subspace of an ℝ-factorizable P-group.'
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
