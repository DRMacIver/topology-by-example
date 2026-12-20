---
name: 'The base of a space with attached lines inherits the $k_3$ property'
kind: transfer
operator: attached-lines
clauses:
  - [~result.k3-space, arg1.k3-space]
status: lean
lean: TopologyByExample.AttachedLines.reflects_kThree
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.AttachedLines.reflects_kThree"
---
## Statement

If the space with [attached lines](../operators/attached-lines.md)
$L(X)$ is a [$k_3$-space](../properties/k3-space.md), so is $X$.

## Proof

Identify $X$ with the [closed zero section](attached-lines-zero-section.md).
Suppose $A\subseteq X$ has closed trace on each compact Hausdorff subspace
of $X$. For every compact Hausdorff subspace $K$ of $L(X)$, the set
$K\cap X$ is closed in $K$ and hence compact Hausdorff. Thus $A\cap K$
is closed in $K\cap X$ and therefore in $K$. The $k_3$ property makes
$A$ closed in $L(X)$, hence in $X$. $\blacksquare$
