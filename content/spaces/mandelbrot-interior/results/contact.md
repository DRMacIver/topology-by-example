---
name: 'A single possible point of contact'
status: lean
lean: TopologyByExample.MandelbrotInterior.subsingleton_closure_inter
order: 12
---
## Statement

The closures of two distinct components of the interior of $M$ have
at most one common point.

## Proof

The Mandelbrot set is [compact](../../mandelbrot-set/compact.md) and
[locally connected](../../mandelbrot-set/locally-connected.md).
Its [exterior](../../mandelbrot-exterior/results/chart.md) is connected.
Apply the [contact theorem](../../../theorems/interior-components-one-contact.md).
In particular the [main cardioid](cardioid.md) and the
[period two disc](period-two.md) cannot touch again after they meet
at $-3/4$. $\blacksquare$
