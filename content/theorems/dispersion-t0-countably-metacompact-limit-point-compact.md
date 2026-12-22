---
name: From limit point compactness to countable compactness with countable dispersion
kind: implication
hypotheses: [has-countable-dispersion-set, countably-metacompact, t0, limit-point-compact]
conclusion: countably-compact
status: lean
lean: TopologyByExample.DispersionMinimal.countablyCompact
---
## Statement

Let $X$ be a [countably metacompact](../properties/countably-metacompact.md) space
with a [countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ is [T₀](../properties/t0.md) and
[limit point compact](../properties/limit-point-compact.md), then $X$ is
[countably compact](../properties/countably-compact.md).

## Proof

If $(U_n)$ were a countable open cover without a finite subcover, then
for each $n$ the complement of $U_0\cup\cdots\cup U_n$ would be a nonempty
closed set. By [closed specialisation](dispersion-closed-specialisation.md)
we could choose a closed point $x_n$ in that complement. Each cover member
contains only finitely many terms, so the range is infinite. At any point
$x$, take a cover member containing it and delete all points of the range
in that member other than $x$. This gives an open neighbourhood witnessing
that $x$ is not an accumulation point of the range, a contradiction. $\blacksquare$
