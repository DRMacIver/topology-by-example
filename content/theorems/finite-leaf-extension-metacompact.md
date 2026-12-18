---
name: Metacompactness of private sequence extensions
kind: transfer
operator: finite-leaf-extension
rule: iff-all
property: metacompact
status: lean
lean: TopologyByExample.FiniteLeafExtension.metacompact_iff
---
## Statement

The [private sequence extension](../operators/finite-leaf-extension.md)
is metacompact if and only if $X$ is metacompact.

## Proof

Suppose $X$ is metacompact. Restrict an open cover of the extension to
$X$ and take a point-finite open refinement there. For each member $V$
of the refinement choose an original cover member $W_V$ containing $V$.
The sets $E(V)\cap W_V$ cover $X$ and are point-finite since membership
requires the projection to lie in $V$. Add all the isolated singletons
of the new points to obtain a point-finite open refinement of the cover.

Conversely, lift an open cover of $X$ to the extension by expanding its
members and restrict a point-finite open refinement to $X$. $\blacksquare$
