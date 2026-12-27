---
name: 'Perfect normality and the square of a compact Hausdorff space'
kind: general
concerns: {properties: [compact, t2, metrizable, perfectly-normal]}
status: lean
lean: TopologyByExample.SplitPower.not_perfect
---
## Statement

Let $X$ be a compact Hausdorff space that is
[not metrizable](../properties/metrizable.md). If $I$ has at least
two elements then $X^I$ is not
[perfectly normal](../properties/perfectly-normal.md).

## Proof

In $X^2$ the diagonal is closed. If it were a $G_\delta$,
[Šneider’s theorem](sneider-compact-t2-gdelta-diagonal-metrizable.md)
would make $X$ metrizable. Thus the square fails perfect normality.
Use one fixed coordinate for the first entry and all other
coordinates for the second to embed the square in $X^I$.
A subspace of a perfectly normal space is perfectly normal, so
the power fails perfect normality as well. $\blacksquare$
