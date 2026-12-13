---
name: A closed extension is paracompact iff the space is compact
kind: transfer
operator: closed-extension
clauses:
  - [~result.paracompact, arg1.compact]
  - [~arg1.compact, result.paracompact]
status: lean
lean: TopologyByExample.ClosedExtension.paracompactSpace_iff
lean_proof: "⟨TopologyByExample.ClosedExtension.paracompactSpace_iff.1, TopologyByExample.ClosedExtension.paracompactSpace_iff.2⟩"
---
## Statement

$X^+$ is [paracompact](../properties/paracompact.md) if and only if $X$ is compact.

## Proof

*If $X$ is compact.* Then $X^+$ is compact by the theorem that [a closed extension is compact iff the space is](closed-extension-compact.md), hence paracompact.

*If $X^+$ is paracompact.* Then $X^+$ is [metacompact](../properties/metacompact.md), so $X$ is compact by the theorem that [a closed extension is metacompact iff the space is compact](closed-extension-metacompact.md). $\blacksquare$
