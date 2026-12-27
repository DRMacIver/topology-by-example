---
name: Hurewicz finite powers give ω-Menger selection
kind: implication
hypotheses: [omega-hurewicz]
conclusion: omega-menger
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaHurewicz.omegaMenger
---
## Statement

A space $X$ that is [Hurewicz in all finite powers](../properties/omega-hurewicz.md)
is [ω-Menger](../properties/omega-menger.md).

## Proof

Given $\omega$-covers $\mathcal U_n$ of $X$, the sets $U^k$ for $U\in\mathcal U_n$
cover $X^k$ because one member contains all the coordinates of any tuple.
For each $k$ use the [indexed Hurewicz property](hurewicz-indexed-selections.md)
on these covers, retaining the labels $U$.

In round $n$ take all the labels selected for $k\le n$.
For any finite subset of $X$, list its points as a tuple of length $k$.
In each sufficiently late round some selected label contains the whole tuple,
and hence the finite set. $\blacksquare$
