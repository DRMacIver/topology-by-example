---
name: The Scott topology on a crossed extension
kind: transfer
operator: crossed-extension
clauses:
  - [~arg1.well-filtered, ~arg1.scott, result.scott]
status: lean
lean: TopologyByExample.CrossedExtension.scott
lean_proof: 'fun _ _ ↦ TopologyByExample.CrossedExtension.scott'
---
## Statement

If $X$ is [well-filtered](../properties/well-filtered.md) and has the
[Scott topology](../properties/scott.md) of its specialisation preorder,
the [crossed extension](../operators/crossed-extension.md) has the Scott
topology of its specialisation preorder.

## Proof

The extension is [well-filtered](crossed-extension-well-filtered.md).
Hence every open set is Scott-open, by the
[first part of the argument for well-filtered $C$-spaces](c-space-well-filtered-implies-scott.md).

Conversely, let $U$ be Scott-open. Its traces on $X$ and on $Z$ are
open. Indeed, a continuous map $f$ from a Scott space to any space
preserves directed suprema for the specialisation preorders. It is
monotone, and if $d$ is a supremum of a directed set $D$, every open
neighbourhood of $f(d)$ has inverse image meeting $D$. Such a
neighbourhood must contain every upper bound of $f(D)$, proving
that $f(d)$ is a least upper bound. Thus $f^{-1}(U)$ is Scott-open
for each of the two inclusions.

By the definition of the extension, $x\le m_x$ in its specialisation
preorder. Since $U$ is upper, it contains $m_x$ whenever it contains
$x$. Together with openness of the two traces this proves openness
of $U$. $\blacksquare$
