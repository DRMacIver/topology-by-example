---
name: 'The closed extension has a σ-locally finite $\pi$-base'
kind: transfer
operator: closed-extension
clauses:
  - [result.sigma-locally-finite-pi-base]
status: lean
lean: TopologyByExample.SigmaLocallyFinitePiBase.closedExtension
---
## Statement

Every [closed extension](../operators/closed-extension.md) has a
[σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md).

## Proof

The singleton of the added point is open and lies in every
nonempty open set. It alone gives a $\pi$-base. $\blacksquare$
