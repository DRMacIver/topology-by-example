---
name: 'Hemicompactness from the compact traces of an enumeration'
kind: general
concerns:
  properties: [k1-space, k-menger, hemicompact, countable]
status: lean
lean: TopologyByExample.CoverGames.compactTraces.analytic_iff_hemicompact
---
## Statement

Let $f\colon\mathbb N\to X$ be a surjection onto a
[compactly coherent](../properties/k1-space.md)
[$k$-Menger](../properties/k-menger.md) space. Then $X$ is
[hemicompact](../properties/hemicompact.md) if and only if the
[compact traces](compact-traces-analytic.md) of $f$ form an analytic
subset of $2^{\mathbb N}$.

## Proof

*Hemicompactness gives analytic traces.* For a cofinal sequence of
compact sets $K_n$, the inverse images $f^{-1}[K_n]$ are cofinal
among the compact traces. Thus the family of traces is analytic by
[the countable generation criterion](compact-traces-analytic.md).

*Analytic traces give hemicompactness.* By the same criterion take a
cofinal sequence of traces $A_n$ and choose compact $K_n$ containing
$f[A_n]$. For each compact $K$, the trace $f^{-1}[K]$ lies in some
$A_n$. Surjectivity gives $K\subseteq f[A_n]\subseteq K_n$.
$\blacksquare$
