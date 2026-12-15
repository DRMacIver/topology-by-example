---
name: A closed extension is submetacompact iff the space is compact
kind: transfer
operator: closed-extension
clauses:
  - [~result.submetacompact, arg1.compact]
  - [~arg1.compact, result.submetacompact]
status: lean
lean: TopologyByExample.SatV3.submetacompactSpace_iff
lean_proof: "⟨TopologyByExample.SatV3.submetacompactSpace_iff.1, TopologyByExample.SatV3.submetacompactSpace_iff.2⟩"
---
## Statement

$X^+$ is [submetacompact](../properties/submetacompact.md) if and only if $X$ is compact.

## Proof

Write $p$ for the added point of $X^+$.

*If $X$ is compact.* Then $X^+$ is compact by the theorem that [a closed extension is compact iff the space is](closed-extension-compact.md), hence metacompact and therefore submetacompact.

*If $X^+$ is submetacompact.* Let $\mathcal{U}$ be an open cover of $X^+$ and let $(\mathcal{V}_n)$ be open covers refining $\mathcal{U}$ such that $p$ lies in only finitely many members of $\mathcal{V}_n$ for some $n$. Every nonempty open subset of $X^+$ contains $p$, so only finitely many members of $\mathcal{V}_n$ are nonempty. Choosing one member of $\mathcal{U}$ containing each nonempty member of $\mathcal{V}_n$ yields a finite subcover of $\mathcal{U}$. Thus $X^+$ is compact, and so is $X$ by the same theorem. $\blacksquare$
