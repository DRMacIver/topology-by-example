---
name: Instantaneous avoidance is a local topological property
kind: general
concerns:
  properties: [metrizable]
status: lean
lean: TopologyByExample.UnstablePoint.instantPush_iff_of_local_homeomorph
---
## Statement

Let $a\in X$ and $b\in Y$ be points of metric spaces. Suppose a
homeomorphism between neighbourhoods carries $a$ to $b$. Then a
homotopy of $X$ starting at the identity and missing $a$ at every
positive time exists if and only if there is such a homotopy of $Y$
missing $b$ at every positive time.

## Proof

Given such a homotopy $H$ of $X$ and a neighbourhood $U$ of $a$,
take an open neighbourhood $V$ of $a$ and $s>0$ so that
$H(V\times[0,s])\subseteq U$. Choose a continuous function
$u:X\to[0,1]$ equal to one at $a$ and zero outside $V$. Then
$$
G(x,t)=H(x,stu(x))
$$
is [supported in $U$](unstable-point-local-invariance.md). It still
misses $a$ at every positive time, since $u$ vanishes only at
points other than $a$.

The restriction, extension by the identity and conjugation arguments
for [homotopical instability](unstable-point-local-invariance.md)
preserve avoidance at every positive time. Applying them to these
supported deformations proves the assertion. $\blacksquare$
