---
name: 'Infinitely many interior components nearby'
status: lean
lean: TopologyByExample.infinite_components_of_mem_frontier_mandelbrotSet
order: 3
---
## Statement

Every neighbourhood of each $b\in B$ contains centres of infinitely many distinct
components of the interior of $M$.

## Proof

Every such neighbourhood contains infinitely many centres by
[accumulation](centres.md). Each component contains [only one](../../mandelbrot-interior/results/unique-centre.md). $\blacksquare$
