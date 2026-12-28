---
name: Compact submaximal spaces are Δ-spaces
kind: implication
hypotheses: [compact, submaximal]
conclusion: delta-set-space
status: lean
lean: TopologyByExample.SubmaximalSpace.deltaSet
---
## Statement

Every [compact](../properties/compact.md)
[submaximal](../properties/submaximal.md) space is a
[$\Delta$-space](../properties/delta-set-space.md).

## Proof

For a function $f\colon X\to\mathbb N$ choose a bound $M$ for
$f$ on the [finite set of nonisolated points](submaximal-compact-nonisolated.md).
The function $g=\max\{M,f\}$ has closed sublevel sets. Indeed,
$\{g\le n\}$ is empty if $n<M$, and otherwise its complement
consists of isolated points. Thus $g$ is a
[majorant](delta-set-space-majorants.md) of the required kind. $\blacksquare$
