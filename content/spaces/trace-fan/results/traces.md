---
name: Nonanalytic compact traces
order: 4
status: lean
lean: TopologyByExample.TraceFan.not_analytic_of_ch
---
## Statement

For every surjection $f\colon\mathbb N\to X$, the family of
[compact traces](../../../theorems/compact-traces-analytic.md) of $f$
is a nonanalytic subset of $2^{\mathbb N}$.

## Proof

The fan is [compactly coherent](../k1-space.md) and
[$k$-Rothberger](../k-rothberger.md), hence
[$k$-Menger](../../../theorems/k-rothberger-implies-k-menger.md).
Analytic traces would therefore give
[hemicompactness](../../../theorems/compact-traces-hemicompact.md),
contrary to the [failure of hemicompactness](../hemicompact.md).
$\blacksquare$
