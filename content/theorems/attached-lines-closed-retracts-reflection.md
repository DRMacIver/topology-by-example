---
name: Closedness of retracts descends from a space with attached lines
kind: transfer
operator: attached-lines
clauses:
  - [~result.closed-retracts, arg1.closed-retracts]
status: lean
lean: TopologyByExample.AttachedLines.reflects_closedRetracts
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.AttachedLines.reflects_closedRetracts"
---
## Statement

If the space with [attached lines](../operators/attached-lines.md)
$L(X)$ has [closed retracts](../properties/closed-retracts.md),
then $X$ has closed retracts.

## Proof

Let $i\colon X\to L(X)$ be the [zero section](attached-lines-zero-section.md)
and $p\colon L(X)\to X$ the continuous projection $p(x,t)=x$. For a retraction $r\colon X\to X$
onto $A$, the composite $i\circ r\circ p$ maps into $i(A)$ and fixes
every point there. Hence $i(A)$ is closed in $L(X)$, and its inverse
image $A$ under $i$ is closed in $X$. $\blacksquare$
