---
name: 'σ-locally finite $\pi$-bases in the open extension'
kind: transfer
operator: open-extension
clauses:
  - [~result.sigma-locally-finite-pi-base, arg1.countable-pi-weight]
  - [~arg1.countable-pi-weight, result.sigma-locally-finite-pi-base]
status: lean
lean: TopologyByExample.SigmaLocallyFinitePiBase.openExtension_iff
lean_proof: >-
  ⟨TopologyByExample.SigmaLocallyFinitePiBase.openExtension_iff.mp,
  TopologyByExample.SigmaLocallyFinitePiBase.openExtension_iff.mpr⟩
---
## Statement

The [open extension](../operators/open-extension.md) of $X$
has a [σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md)
if and only if $X$ has [countable $\pi$-weight](../properties/countable-pi-weight.md).

## Proof

Any open cover contains the whole space, which is the only
open set containing the added point. Thus the extension is
compact, and $X$ is open in it. Apply the
[criterion for compact extensions by one point](sigma-locally-finite-pi-base-compact-point-extension.md). $\blacksquare$
