---
name: A closed extension is metacompact iff the space is compact
kind: transfer
operator: closed-extension
clauses:
  - [~result.metacompact, arg1.compact]
  - [~arg1.compact, result.metacompact]
status: lean
lean: TopologyByExample.ClosedExtension.metacompactSpace_iff
lean_proof: "⟨TopologyByExample.ClosedExtension.metacompactSpace_iff.1, TopologyByExample.ClosedExtension.metacompactSpace_iff.2⟩"
---
## Statement

$X^+$ is [metacompact](../properties/metacompact.md) if and only if $X$ is compact.

## Proof

Write $p$ for the added point of $X^+$.

*If $X$ is compact.* Then $X^+$ is compact by the theorem that [a closed extension is compact iff the space is](closed-extension-compact.md), hence metacompact.

*If $X^+$ is metacompact.* Let $\mathcal{U}$ be an open cover of $X^+$, and let $\mathcal{V}$ be a point-finite open refinement of $\mathcal{U}$. Because every nonempty open subset of $X^+$ contains $p$, point-finiteness of $\mathcal{V}$ at $p$ implies that only finitely many members of $\mathcal{V}$ are nonempty. Choosing one member of $\mathcal{U}$ containing each nonempty member of $\mathcal{V}$ yields a finite subcover of $\mathcal{U}$. Thus $X^+$ is compact, and so is $X$ by the same theorem. $\blacksquare$
