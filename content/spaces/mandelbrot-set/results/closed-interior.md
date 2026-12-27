---
name: 'Recovering the set from its interior'
status: lean
lean: TopologyByExample.closure_interior_mandelbrotSet
order: 8
---
## Statement

$\overline{\operatorname{int}M}=M$.

## Proof

Every point of $\partial M$ is a
[limit of centres](../../mandelbrot-boundary/results/centres.md), all of which are
interior points. The reverse inclusion follows from [compactness](../compact.md). $\blacksquare$
