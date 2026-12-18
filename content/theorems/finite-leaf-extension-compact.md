---
name: Compactness of private sequence extensions
kind: transfer
operator: finite-leaf-extension
rule: iff-all
property: compact
status: lean
lean: TopologyByExample.FiniteLeafExtension.compact_iff
---
## Statement

The [private sequence extension](../operators/finite-leaf-extension.md)
is compact if and only if $X$ is compact.

## Proof

For every compact $K\subseteq X$, the expansion $E(K)$ is compact.
Given an open cover of $E(K)$, choose for each $x\in K$ a basic
neighbourhood $B(U_x,F_x)$ inside a cover member. Finitely many
$U_x$ cover $K$. The corresponding cover members cover $E(K)$
except possibly for points in the union of the finitely many $F_x$.
Finitely many further members cover these remaining points.

Take $K=X$ for one implication. Conversely, $X$ is closed in its
extension. $\blacksquare$
