---
name: Dense isolated points in repeated dense attachments
kind: transfer
operator: dense-attachment
conditions: [arg1.nonempty, arg2.nontrivial]
clauses:
  - [~arg1.separable, ~arg1.t1, ~arg2.t1, ~arg2.dense-isolated-points, result.dense-isolated-points]
status: lean
lean: TopologyByExample.DenseAttachment.denseIsolated
lean_proof: "fun s x t d ↦ by have := s; have := x; have := t; exact TopologyByExample.DenseAttachment.denseIsolated d"
---
## Statement

Let $X$ be nonempty and [separable](../properties/separable.md) and let $T$ have at least two points. If both spaces are [T₁](../properties/t1.md) and $T$ has [dense isolated points](../properties/dense-isolated-points.md), so does the [repeated dense attachment](../operators/dense-attachment.md) $\mathcal D(X,T)$.

## Proof

Consider a nonempty open set $U$. If it meets the $n$-th leaf away from the root, its trace there contains an isolated point of $T$ different from the root. Specifying just that value of the $n$-th coordinate isolates the point in the attachment.

Suppose instead that $U$ is contained in the core. About one of its points choose a basic neighbourhood contained in $U$, with open first-coordinate set $V$ and restrictions on only finitely many other coordinates, indexed by $F$. Whenever $d_n\in V$ we must have $n\in F$, for otherwise the whole $n$-th leaf lies in $U$. By density the finite set $\{d_n:n\in F\}$ contains $V$, since it is closed. The part of $U$ over $V$ is a nonempty finite open set in a T₁ space, so all its points are isolated. $\blacksquare$
