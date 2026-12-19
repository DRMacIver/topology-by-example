---
name: 'Attaching lines to a strongly connected space preserves closed retracts'
kind: transfer
operator: attached-lines
clauses:
  - [~arg1.strongly-connected, ~arg1.closed-retracts, result.closed-retracts]
status: lean
lean: TopologyByExample.AttachedLines.closedRetracts
lean_proof: "fun h k ↦ by let := h; let := k; exact TopologyByExample.AttachedLines.closedRetracts"
---
## Statement

If $X$ is [strongly connected](../properties/strongly-connected.md)
and has [closed retracts](../properties/closed-retracts.md), then
the space with [attached lines](../operators/attached-lines.md)
$L(X)$ has closed retracts.

## Proof

Let $r:L(X)\to L(X)$ be a retraction with image $A$, and write
$r(x,t)=(b(x,t),h(x,t))$. Both coordinates are
[continuous](attached-lines-zero-section.md).
A point belongs to $A$ precisely when $r$ fixes it.

On the line over $x$ this requires $b(x,t)=x$ and $h(x,t)=t$.
The first condition is closed since $X$ is
[$T_1$](closed-retracts-implies-t1.md), and the second since
$\mathbb R$ is Hausdorff.

On the zero section, strong connectedness makes $h(x,0)$ constant if
$X$ is nonempty. If $A$ meets this section, that constant is zero,
so $r$ restricts to a retraction of $X$. Its image is the trace of
$A$ on the section and is closed by hypothesis. The empty trace is
also closed. Thus all the defining tests for closedness hold for $A$.
$\blacksquare$
