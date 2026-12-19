---
name: 'The base of a space with attached lines inherits the $k_2$ property'
kind: transfer
operator: attached-lines
clauses:
  - [~result.k2-space, arg1.k2-space]
status: lean
lean: TopologyByExample.AttachedLines.reflects_kTwo
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.AttachedLines.reflects_kTwo"
---
## Statement

If the space with [attached lines](../operators/attached-lines.md)
$L(X)$ is [compactly generated](../properties/k2-space.md), so is $X$.

## Proof

Let $A\subseteq X$ have closed inverse image under every continuous map
from a compact Hausdorff space. Write $i$ and $r$ for the
[zero section and projection](attached-lines-zero-section.md).
Composing test maps into $L(X)$ with $r$ shows that $r^{-1}(A)$ passes
the same tests in $L(X)$. Thus $r^{-1}(A)$ is closed, and so is
$i^{-1}(r^{-1}(A))=A$. $\blacksquare$
