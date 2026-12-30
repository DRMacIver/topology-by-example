---
name: 'Hereditary Rothberger selection in every finite power'
order: 2
status: lean
lean: TopologyByExample.BooleanLuzin.example_subspace
---
## Statement

For each finite $m$, every subspace of $X^m$ is
[Rothberger](../../../properties/rothberger.md), where $X$ is the
[clopen refinement](../index.md).

## Proof

The injection $e:X\to\mathbb R$ retaining the coordinates has range
$S$. If $x$ is in a refined open set $W$, take an ordinary open $U$
with $x\in U^*\subseteq W$. Then $e(x)\in\overline U$ and
$e^{-1}(U)\subseteq U^*$ by convergence of the ultrafilters.
Apply [hereditary Rothberger selection for generic images](../../../theorems/generic-image-rothberger-powers.md). $\blacksquare$
