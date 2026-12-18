---
name: Anticompactness in a private extension
kind: transfer
operator: private-extension
rule: iff-all
property: anticompact
status: lean
lean: TopologyByExample.PrivateExtension.anticompact_iff
---
## Statement

The [private extension](../operators/private-extension.md) is anticompact
if and only if $X$ is anticompact.

## Proof

A compact set projects to a compact set, and each fibre has three
points. Conversely a compact subset of $X$ remains compact under the
inclusion. $\blacksquare$
