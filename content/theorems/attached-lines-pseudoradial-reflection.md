---
name: 'The base of a space with attached lines inherits pseudoradiality'
kind: transfer
operator: attached-lines
clauses:
  - [~result.pseudoradial, arg1.pseudoradial]
status: lean
lean: TopologyByExample.AttachedLines.pseudo
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.AttachedLines.pseudo"
---
## Statement

If the space with [attached lines](../operators/attached-lines.md) $L(X)$
is [pseudoradial](../properties/pseudoradial.md), then so is $X$.

## Proof

Write $i$ and $r$ for the [zero section and projection](attached-lines-zero-section.md).
If $A\subseteq X$ contains the limits of all its transfinite sequences,
then $r^{-1}(A)$ does too, by continuity of $r$. Thus $r^{-1}(A)$ is
closed in $L(X)$ and $A=i^{-1}(r^{-1}(A))$ is closed in $X$. $\blacksquare$
