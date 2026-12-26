---
name: Weak contractibility of finite support extensions of totally separated spaces
kind: transfer
operator: finite-support-extension
clauses:
  - [~arg1.totally-separated, result.weakly-contractible]
status: lean
lean: TopologyByExample.FiniteSupportExtension.weakContractible
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.FiniteSupportExtension.weakContractible"
---
## Statement

The [finite support extension](../operators/finite-support-extension.md)
of a [totally separated](../properties/totally-separated.md) space is
[weakly contractible](../properties/weakly-contractible.md).

## Proof

The empty support supplies a vertex even if there are no original points.
Every continuous image of a positive-dimensional sphere is compact and
connected, hence [finite](finite-support-extension-connected-compacta.md).
The zero-sphere has just two points. In every dimension the map therefore
[contracts](finite-support-extension-nullhomotopy.md). $\blacksquare$
