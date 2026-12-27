---
name: A compact obstruction to contracting a finite support extension
kind: transfer
operator: finite-support-extension
clauses:
  - [~arg1.totally-separated, ~result.contractible, arg1.anticompact]
status: lean
lean: TopologyByExample.FiniteSupportExtension.anticompact_of_contractible
lean_proof: >-
  fun h k ↦ by let := h; let := k; exact TopologyByExample.FiniteSupportExtension.anticompact_of_contractible
---
## Statement

If $X$ is [totally separated](../properties/totally-separated.md)
and its [finite support extension](../operators/finite-support-extension.md)
is [contractible](../properties/contractible.md), then $X$ is
[anticompact](../properties/anticompact.md).

## Proof

A contraction restricts to a nullhomotopy of the inclusion of each
compact subset of $X$ into the extension. Such an inclusion has
[finite image](finite-support-extension-nullhomotopy.md). $\blacksquare$
