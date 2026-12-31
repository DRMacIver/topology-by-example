---
name: The half-interval extension of a nonempty space is compact iff the space is
kind: transfer
operator: half-interval-extension
conditions: [arg1.nonempty]
clauses:
  - [~arg1.compact, result.compact]
  - [~result.compact, arg1.compact]
status: lean
lean: TopologyByExample.HalfIntervalExtension.compactSpace_iff
lean_proof: "⟨TopologyByExample.HalfIntervalExtension.compactSpace_iff.mpr, TopologyByExample.HalfIntervalExtension.compactSpace_iff.mp⟩"
---
## Statement

If $X$ is nonempty, its [half-interval extension](../operators/half-interval-extension.md) $X \cup (0, 1]$ is [compact](../properties/compact.md) if and only if $X$ is.

## Proof

Because $X$ is a closed subspace, compactness of $X \cup (0, 1]$ passes down to $X$. Conversely, suppose $X$ is compact and nonempty, and let $\mathcal{U}$ be an open cover of $X \cup (0, 1]$. A finite subfamily covers the closed copy of $X$; choosing one $U_0 \in \mathcal{U}$ that meets $X$ yields $\varepsilon > 0$ such that $(0, \varepsilon) \subseteq U_0$, leaving the compact closed interval $[\varepsilon/2, 1]$ covered by finitely many remaining sets from $\mathcal{U}$. $\blacksquare$
