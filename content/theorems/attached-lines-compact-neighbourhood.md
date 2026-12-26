---
name: "A compact neighbourhood on an attached line"
kind: transfer
operator: attached-lines
clauses:
  - [~result.nowhere-locally-compact]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.AttachedLines.not_nowhereLocallyCompact
---
## Statement

If $X$ is nonempty, some point of $L(X)$ with
[attached lines](../operators/attached-lines.md) has a compact
neighbourhood.

## Proof

On the line at $x\in X$, the image of $[1,3]$ is compact by
continuity of the inclusion. It contains the image of $(1,3)$, an
open neighbourhood of $(x,2)$ in $L(X)$. $\blacksquare$
