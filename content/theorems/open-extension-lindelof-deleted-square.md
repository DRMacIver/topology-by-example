---
name: The deleted square of an open extension
kind: transfer
operator: open-extension
clauses:
  - [~result.lindelof-deleted-square, arg1.lindelof]
  - [~arg1.lindelof, result.lindelof-deleted-square]
status: lean
lean: TopologyByExample.OpenExtension.lindelofDeletedSquare_iff
lean_proof: >-
  ⟨TopologyByExample.OpenExtension.lindelofDeletedSquare_iff.mp,
  TopologyByExample.OpenExtension.lindelofDeletedSquare_iff.mpr⟩
---
## Statement

The [open extension](../operators/open-extension.md) of $X$ has a
[Lindelöf deleted square](../properties/lindelof-deleted-square.md) if and
only if $X$ is Lindelöf.

## Proof

Write $Y=X\cup\{p\}$ for the extension. In its deleted square the set
$X\times\{p\}$ is closed, being the trace of $Y\times\{p\}$. This copy
of $X$ is therefore Lindelöf if the deleted square is.

Conversely, suppose $X$ is Lindelöf. From an open cover of the deleted
square take countably many members covering both $X\times\{p\}$ and
$\{p\}\times X$. A member containing $(x,p)$ contains every $(x,y)$
with $y\ne x$, since the only neighbourhood of $p$ in $Y$ is $Y$ itself.
Thus the chosen members cover the deleted square. $\blacksquare$
