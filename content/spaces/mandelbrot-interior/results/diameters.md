---
name: 'Only finitely many components above any positive size'
status: lean
lean: TopologyByExample.MandelbrotInterior.finite_large_components
order: 13
---
## Statement

For each $\varepsilon>0$, only finitely many components of the
interior of $M$ have Euclidean diameter at least $\varepsilon$.

## Proof

The components have [Jordan boundaries](jordan.md) of the [same
diameter](../../../theorems/null-interior-components.md) as the components themselves. These curves lie in the
[finitely Suslinian boundary of $M$](../../mandelbrot-boundary/results/finitely-suslinian.md).
Two of them have [at most one point in common](contact.md).
The [one-point contact bound](../../../theorems/finitely-suslinian-contacts.md)
therefore applies to the curves of diameter at least $\varepsilon$. $\blacksquare$
