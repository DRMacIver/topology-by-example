---
name: 'The double-power-continuum single-point blow-up has $\alpha_{1.5}$ exactly when the space does'
kind: transfer
operator: single-point-super-blowup
rule: iff-all
property: alpha-1-5
status: lean
lean: TopologyByExample.Alpha.half_singlePointBy_iff
lean_proof: TopologyByExample.Alpha.half_singlePointBy_iff (I := TopologyByExample.IndiscreteSuperReal)
---
## Statement

The [double-power-continuum single-point blow-up](../operators/single-point-super-blowup.md)
of $X$ has [$\alpha_{1.5}$](../properties/alpha-1-5.md) if and only
if $X$ does.

## Proof

The original space embeds by the inclusion, so
[heredity](alpha-properties-hereditary.md) gives one direction.
For the converse, the construction adds $2^{2^{\mathfrak c}}$ copies over just
one point when $X$ is nonempty, and leaves the empty space
unchanged. Apply the [theorem on adjoining indiscrete copies](alpha-1-5-finite-copies.md).
$\blacksquare$
