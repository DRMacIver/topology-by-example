---
name: Compact spaces are weakly locally compact
kind: implication
hypotheses: [compact]
conclusion: weakly-locally-compact
status: lean
lean: instance
cross_ids:
  pi-base: [T000006, T000007]
---
## Statement

Every compact space is [weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

If $X$ is compact, then $X$ itself is a compact neighbourhood of every point:
it is compact and contains the open set $X$. $\blacksquare$
