---
name: 'A diameter bound for disjoint continua'
status: lean
lean: TopologyByExample.MandelbrotBoundary.isFinitelySuslinian
order: 19
---
## Statement

$B$ is finitely Suslinian. For every $\varepsilon>0$ a disjoint family
of subcontinua of $B$ of diameter at least $\varepsilon$ is finite.

## Proof

The [Mandelbrot set](../../mandelbrot-set/index.md) is
[compact](../../mandelbrot-set/compact.md), [connected](../../mandelbrot-set/connected.md)
and [locally connected](../../mandelbrot-set/locally-connected.md).
Its [complement is connected](../../mandelbrot-exterior/connected.md).
Apply the [boundary criterion](../../../theorems/finitely-suslinian-boundary.md). $\blacksquare$
