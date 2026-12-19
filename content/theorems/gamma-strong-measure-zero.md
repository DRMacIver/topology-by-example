---
name: Pseudometric images of γ-spaces have strong measure zero
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.GerlitsNagy.strongMeasureZero_range
---
## Statement

Let $X$ satisfy the [selection principle](selection-principles.md)
$S_1(\Omega,\Gamma)$ for open
[$\omega$-covers and $\gamma$-covers](gamma-and-omega-covers.md).
If $f:X\to M$ is continuous with $M$ a nonempty pseudometric space,
then $f[X]$ has [strong measure zero](delta-strong-measure-zero.md).

## Proof

Apply the selection principle to a constant sequence of open
$\omega$-covers. The resulting $\gamma$-subcover contains a
sequence of distinct members. Each point belongs to all but finitely
many of them, so their lower limit is $X$. This proves the
[$\delta$ property](delta-cover-by-finite-tests.md).
The [image theorem for $\delta$-spaces](delta-strong-measure-zero.md)
now applies. $\blacksquare$
