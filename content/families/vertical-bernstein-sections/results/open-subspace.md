---
name: 'A homogeneous connected open subspace failing countable dense homogeneity'
order: 27
status: lean
lean: TopologyByExample.VerticalBernstein.pair_exists
axioms: [ch]
references:
  - source: van-mill-reed-1990-open-problems
    locator: 'Fitzpatrick and Zhou, ch. 15, Problem 2′, second question, p. 256 (385)'
  - source: van-mill-reed-1990-open-problems
    locator: 'Watson, ch. 4, §10, Problem 65, p. 59 (133)'
---
## Statement

Under [CH](../../../axioms/ch.md) there is a connected countable dense
homogeneous metrizable space with a connected homogeneous open subspace
that fails countable dense homogeneity.

## Proof

Take $X=P$ in the [complete triple](construction.md). The
[ambient result](ambient.md) gives connectedness and countable dense
homogeneity. Both $X$ and $Y=X\cap H$ are metrizable as subspaces of
$V$, and $Y$ is open in $X$.

The punctured complex plane is connected, so $Y$ is
[connected](connectedness.md). Any nonzero multiplier preserves the
punctured plane. Thus $Y$ is [homogeneous](../values/homogeneous.md),
but [fails countable dense homogeneity](../values/not-cdh.md). $\blacksquare$
