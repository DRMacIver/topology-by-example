---
name: Pseudometric images of Rothberger spaces have strong measure zero
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.Rothberger.strongMeasureZero_range
concerns: {properties: [rothberger]}
---
## Statement

If $X$ is [Rothberger](../properties/rothberger.md) and $f:X\to M$
is continuous with $M$ a nonempty pseudometric space, then $f[X]$
has [strong measure zero](delta-strong-measure-zero.md).

## Proof

Given positive radii $\varepsilon_n$, cover $X$ for each $n$ by the
inverse images of all open balls in $M$ of radius $\varepsilon_n$.
If one of these balls covers the image, use it at that index and
choose arbitrary centres elsewhere. Otherwise each cover consists of
proper open sets. The Rothberger property selects one inverse image
from each cover so that the choices cover $X$. The corresponding
balls cover $f[X]$. $\blacksquare$
