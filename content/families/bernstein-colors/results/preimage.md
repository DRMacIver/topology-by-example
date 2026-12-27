---
name: 'Continuous injective preimages'
order: 10
status: lean
lean: TopologyByExample.CDHBernstein.Bernstein.preimage
---
## Statement

If $X$ is a Bernstein set in a Polish space $V$ and $e:Z\to V$ is
a continuous injection from a Polish space, then $e^{-1}(X)$ is a
Bernstein set in $Z$.

## Proof

Every uncountable closed subset of $Z$ contains a
[Cantor square](two-cantor.md). Its image under $e$ is compact and
uncountable, so it is closed in $V$ and meets both colours.
Thus the original closed set meets $e^{-1}(X)$ and its complement. $\blacksquare$
