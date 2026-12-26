---
name: 'Pseudonormal Prüfer surfaces up to the bounding number'
kind: general
status: lean
lean: TopologyByExample.Pruefer.spectrum_of_le
---
## Statement

For every cardinal $\kappa\le\mathfrak b$ there is a
[pseudonormal Prüfer surface](../families/prufer-surfaces/index.md)
with $\kappa$ centres.

## Proof

The [graph codes of a bounding scale](prufer-scale-centres.md) give a
$\lambda$-set in Cantor space of cardinality $\mathfrak b$.
Any subset of size $\kappa$ is again a $\lambda$-set, since each
countable subset is relatively $G_\delta$ even in the larger set.
Apply the [centre set criterion](prufer-cardinal-spectrum.md). $\blacksquare$
