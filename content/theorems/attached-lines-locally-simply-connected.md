---
name: Attaching lines preserves local simple connectedness
kind: transfer
operator: attached-lines
clauses:
  - [~arg1.locally-simply-connected, result.locally-simply-connected]
status: lean
lean: TopologyByExample.AttachedLines.localSimple
---
## Statement

If $X$ is [locally simply connected](../properties/locally-simply-connected.md),
then the space with [attached lines](../operators/attached-lines.md)
$L(X)$ is locally simply connected.

## Proof

Off the [zero section](attached-lines-zero-section.md), open intervals
avoiding the origin in a single line form a neighbourhood base.
They are contractible and hence [simply connected](contractible-implies-simply-connected.md).

Let $U$ be an open neighbourhood of $(a,0)$. Take a simply connected
open neighbourhood $A$ of $a$ with $A\times\{0\}\subseteq U$.
For each $x\in A$ choose an open interval $I_x$ about $0$ such that
$\{x\}\times I_x\subseteq U$. The union
$$
V=\bigcup_{x\in A}\{x\}\times I_x
$$
is open by its traces on the zero section and the individual lines.
The [homotopy along the lines](attached-lines-homotopy-equivalence.md)
sending $(x,t)$ to $(x,st)$ preserves $V$ for $0\le s\le 1$.
Decreasing $s$ from $1$ to $0$ retracts $V$ onto $A\times\{0\}$ by
a deformation fixing the latter. Thus $V$ is simply connected.
$\blacksquare$
