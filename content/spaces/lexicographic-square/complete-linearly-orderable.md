---
value: true
status: lean
lean: TopologyByExample.LexicographicSquare.exists_completeLinearOrder_orderTopology
---
## Proof

The topology is the order topology of the lexicographic order, so it suffices
to show that this order is complete. The interval $I = [0, 1]$ with its usual
order is a complete linear order: a subset of $I$ is bounded in $\mathbb{R}$, so
if it is nonempty it has a least upper bound and a greatest lower bound in
$\mathbb{R}$, and these lie in $I$; the empty set has least upper bound $0$ and
greatest lower bound $1$. So the lexicographic order on $I^2 = I \times I$ is
complete, by the theorem that
[a lexicographic product of two complete linear orders is complete](../../theorems/lexicographic-product-complete.md).
$\blacksquare$

Consequently the square is compact, by the theorem that
[completely linearly orderable spaces are compact](../../theorems/complete-linearly-orderable-implies-compact.md),
and hence Lindelöf, by the theorems that
[compact spaces are σ-compact](../../theorems/compact-implies-sigma-compact.md) and
[σ-compact spaces are Lindelöf](../../theorems/sigma-compact-implies-lindelof.md). It is
[linearly orderable](../../theorems/complete-linearly-orderable-implies-linearly-orderable.md),
and so Hausdorff, because
[linearly orderable spaces are Hausdorff](../../theorems/linearly-orderable-implies-t2.md).
