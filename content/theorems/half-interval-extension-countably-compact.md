---
name: The half-interval extension of a nonempty space is countably compact iff the space is
kind: transfer
operator: half-interval-extension
conditions: [arg1.nonempty]
clauses:
  - [~arg1.countably-compact, result.countably-compact]
  - [~result.countably-compact, arg1.countably-compact]
status: lean
lean: TopologyByExample.HalfIntervalExtension.countablyCompactSpace_iff
lean_proof: "⟨TopologyByExample.HalfIntervalExtension.countablyCompactSpace_iff.mpr, TopologyByExample.HalfIntervalExtension.countablyCompactSpace_iff.mp⟩"
---
## Statement

If $X$ is nonempty, its [half-interval extension](../operators/half-interval-extension.md) $X \cup (0, 1]$ is [countably compact](../properties/countably-compact.md) if and only if $X$ is.

## Proof

Because $X$ sits inside $X \cup (0, 1]$ as a closed subspace, countable compactness of $X \cup (0, 1]$ descends to $X$. Conversely, if $X$ is countably compact and nonempty, any countable open cover admits a finite subfamily covering $X$; picking one covering set that meets $X$ captures an interval $(0, \varepsilon)$, leaving the compact subset $[\varepsilon/2, 1]$ to be covered by finitely many remaining sets from the cover. $\blacksquare$
