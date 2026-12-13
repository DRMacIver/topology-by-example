---
name: A closed extension is countably paracompact iff the space is countably compact
kind: transfer
operator: closed-extension
clauses:
  - [~result.countably-paracompact, arg1.countably-compact]
  - [~arg1.countably-compact, result.countably-paracompact]
status: lean
lean: TopologyByExample.ClosedExtension.countablyParacompactSpace_iff
lean_proof: "⟨TopologyByExample.ClosedExtension.countablyParacompactSpace_iff.1, TopologyByExample.ClosedExtension.countablyParacompactSpace_iff.2⟩"
---
## Statement

$X^+$ is [countably paracompact](../properties/countably-paracompact.md) if and only if $X$ is [countably compact](../properties/countably-compact.md).

## Proof

*If $X$ is countably compact.* Then $X^+$ is countably compact by the theorem that [a closed extension is countably compact iff the space is](closed-extension-countably-compact.md), so every countable open cover of $X^+$ has a finite subcover, which is in particular a locally finite open refinement.

*If $X^+$ is countably paracompact.* Then $X^+$ is [countably metacompact](../properties/countably-metacompact.md), so $X$ is countably compact by the theorem that [a closed extension is countably metacompact iff the space is countably compact](closed-extension-countably-metacompact.md). $\blacksquare$
