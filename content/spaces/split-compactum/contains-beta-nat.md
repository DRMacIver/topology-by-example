---
value: false
status: lean
lean: TopologyByExample.SplitCompactum.noBeta
---
Suppose $\beta\mathbb N$ embeds in $K$. Every free ultrafilter is
nonisolated, since the principal ultrafilters are
[dense](../stone-cech-naturals/separable.md). Thus the image of the
free ultrafilters lies in $R$, since all points of $N$ are
[isolated](has-isolated-point.md).

The free ultrafilters themselves contain [a copy of $\beta\mathbb N$](../stone-cech-remainder/results/compactification-copy.md).
The image of this copy has a countable dense subset $D\subseteq R$,
so the copy lies in the [second-countable closure](results/second-countable-closure.md)
of $D$. But a compact second-countable space is sequentially compact,
whereas $\beta\mathbb N$ is
[not sequentially compact](../stone-cech-naturals/sequentially-compact.md).
$\blacksquare$
