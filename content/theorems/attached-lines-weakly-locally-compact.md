---
name: "Compact neighbourhoods at the roots of attached lines"
kind: transfer
operator: attached-lines
clauses:
  - [~arg1.t1, ~result.weakly-locally-compact, arg1.discrete]
status: lean
lean: TopologyByExample.AttachedLines.discrete_of_weaklyLocallyCompact
lean_proof: "fun h k ↦ by let := h; let := k; exact TopologyByExample.AttachedLines.discrete_of_weaklyLocallyCompact"
---
## Statement

Let $X$ be [$T_1$](../properties/t1.md). If $L(X)$ with
[attached lines](../operators/attached-lines.md) is
[weakly locally compact](../properties/weakly-locally-compact.md),
then $X$ is [discrete](../properties/discrete.md).

## Proof

Take a compact neighbourhood of $(x,0)$ and choose an open
neighbourhood inside it. The trace of this open set on the zero
section is a neighbourhood $V$ of $x$. On each line rooted in $V$,
choose one nonzero point of the open set. Every subset of these
points has empty trace on the zero section and finite trace on every
line, so it is closed. This gives a closed discrete subspace of a
compact space, hence a finite set. Thus $V$ is finite. Removing its
points other than $x$ gives an open singleton since $X$ is $T_1$. $\blacksquare$
