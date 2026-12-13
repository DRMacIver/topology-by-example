---
name: A closed extension is countably metacompact iff the space is countably compact
kind: transfer
operator: closed-extension
clauses:
  - [~result.countably-metacompact, arg1.countably-compact]
  - [~arg1.countably-compact, result.countably-metacompact]
status: lean
lean: TopologyByExample.ClosedExtension.countablyMetacompactSpace_iff
lean_proof: "⟨TopologyByExample.ClosedExtension.countablyMetacompactSpace_iff.1, TopologyByExample.ClosedExtension.countablyMetacompactSpace_iff.2⟩"
---
## Statement

$X^+$ is [countably metacompact](../properties/countably-metacompact.md) if and only if $X$ is [countably compact](../properties/countably-compact.md).

## Proof

Write $p$ for the added point of $X^+$.

*If $X$ is countably compact.* Then $X^+$ is countably compact by the theorem that [a closed extension is countably compact iff the space is](closed-extension-countably-compact.md), so every countable open cover of $X^+$ has a finite subcover, which is in particular a point-finite open refinement.

*If $X^+$ is countably metacompact.* Every countable open cover of $X^+$ has a point-finite open refinement $\mathcal{V}$. Because every nonempty open subset of $X^+$ contains $p$, point-finiteness of $\mathcal{V}$ at $p$ implies that only finitely many members of $\mathcal{V}$ are nonempty, yielding a finite subcover. Thus $X^+$ is countably compact, and so is $X$ by the same theorem. $\blacksquare$
