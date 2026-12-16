---
name: 'Ultrafilters give a lower bound on cardinality'
kind: implication
hypotheses: [compact, t2, zero-set-f-space, ~finite]
conclusion: ~cardinality-less-than-2-to-c
status: lean
lean: TopologyByExample.ZeroSetFSpace.large
cross_ids:
  pi-base: [T000942]
---
## Statement

Every infinite compact Hausdorff [F-space in the zero-set sense](../properties/zero-set-f-space.md) has cardinality at least $2^{\mathfrak c}$.

## Proof

Disjoint cozero sets have disjoint closures, since their separating
zero sets are closed. Thus the space [contains a copy](f-space-compact-t2-infinite-implies-contains-beta-nat.md) of
$\beta\mathbb N$. Its points correspond to the ultrafilters on
$\mathbb N$, of which there are $2^{\mathfrak c}$.
$\blacksquare$
