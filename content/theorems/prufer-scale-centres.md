---
name: 'An uncountable set of centres from a bounding scale'
kind: general
status: lean
lean: TopologyByExample.Pruefer.scaleCentres_profile
---
## Statement

Let $(f_\alpha)_{\alpha<\mathfrak b}$ be a
[$\mathfrak b$-scale](bounding-scales.md). Identify
$\mathbb N^2$ with $\mathbb N$ and view the characteristic functions
of the graphs of the $f_\alpha$ as binary sequences. Their images in
the real Cantor set under the usual Cantor homeomorphism form a
[$\lambda$-set](../families/prufer-surfaces/index.md) of cardinality
$\mathfrak b$.

## Proof

The [graphs](../families/psi-spaces/results/scale-graphs.md)
are pairwise almost disjoint and admit a partitioner for each
countable subfamily. Consequently their
[characteristic functions](../families/psi-spaces/results/codes.md)
form a $\lambda$-set. Distinct graphs give distinct characteristic
functions. Both cardinality and the relative $G_\delta$ condition are
preserved by the Cantor homeomorphism. $\blacksquare$
