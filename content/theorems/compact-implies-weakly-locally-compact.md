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

Every compact space is
[weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

Let $X$ be compact and $x \in X$. The set $X$ is compact, and it is an open set
containing $x$, so it is a compact neighbourhood of $x$. $\blacksquare$
