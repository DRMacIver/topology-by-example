---
name: The half-interval extension of a nonempty space is sequentially compact iff the space is
kind: transfer
operator: half-interval-extension
conditions: [arg1.nonempty]
clauses:
  - [~arg1.sequentially-compact, result.sequentially-compact]
  - [~result.sequentially-compact, arg1.sequentially-compact]
status: lean
lean: TopologyByExample.HalfIntervalExtension.seqCompactSpace_iff
lean_proof: "⟨TopologyByExample.HalfIntervalExtension.seqCompactSpace_iff.mpr, TopologyByExample.HalfIntervalExtension.seqCompactSpace_iff.mp⟩"
---
## Statement

If $X$ is nonempty, its [half-interval extension](../operators/half-interval-extension.md) $X \cup (0, 1]$ is [sequentially compact](../properties/sequentially-compact.md) if and only if $X$ is.

## Proof

Since $X$ is closed in $X \cup (0, 1]$, sequential compactness transfers down to $X$. Conversely, if $X$ is sequentially compact and nonempty, every sequence in $X \cup (0, 1]$ either has a subsequence inside $X$, which converges in $X$ and hence in $X \cup (0, 1]$, or is eventually inside $(0, 1]$, where it has a subsequence converging in $[0, 1]$: if the limit is positive it converges in $(0, 1]$, while if the limit is $0$ the subsequence converges to every point of $X$. $\blacksquare$
