---
name: H-closedness of the refined Stone–Čech product
kind: transfer
operator: h-closed-envelope
clauses:
  - [result.h-closed]
status: lean
lean: TopologyByExample.HClosedEnvelope.hClosed
---
## Statement

The [refined Stone–Čech product](../operators/h-closed-envelope.md) $E(X)$ is
[H-closed](../properties/h-closed.md) for every space $X$.

## Proof

Write $P=\beta X\times(\mathbb N\cup\{\infty\})$ for the compact Hausdorff product.
The refinement preserves Hausdorffness. The set $D$ declared open contains
all the finite levels, so is dense in $P$. Every nonempty refined open set
contains $U\cap D$ for some nonempty open $U$ of $P$. Thus $D$ stays dense.

Given an open cover of the refinement, for each point $z$ choose a cover
member $W_z$ containing it. By definition there is an open neighbourhood
$V_z$ of $z$ in $P$ with $V_z\cap D\subseteq W_z$. Finitely many of the
$V_z$ cover $P$, so the corresponding $W_z$ cover $D$. Their union is dense,
giving the claim by the [dense union criterion](quasi-h-closed-dense-union.md). $\blacksquare$
