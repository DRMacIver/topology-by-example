---
name: 'σ-locally finite $\pi$-bases in the one-point compactification'
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.sigma-locally-finite-pi-base, arg1.countable-pi-weight]
  - [~arg1.countable-pi-weight, result.sigma-locally-finite-pi-base]
status: lean
lean: TopologyByExample.SigmaLocallyFinitePiBase.onePoint_iff
lean_proof: >-
  ⟨TopologyByExample.SigmaLocallyFinitePiBase.onePoint_iff.mp,
  TopologyByExample.SigmaLocallyFinitePiBase.onePoint_iff.mpr⟩
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md) of $X$
has a [σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md)
if and only if $X$ has [countable $\pi$-weight](../properties/countable-pi-weight.md).

## Proof

An open cover has a member containing the added point, whose
complement is compact and hence covered by finitely many members. Thus the extension is
compact, and $X$ is open in it. Apply the
[criterion for compact extensions by one point](sigma-locally-finite-pi-base-compact-point-extension.md). $\blacksquare$
