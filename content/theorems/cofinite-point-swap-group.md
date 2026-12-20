---
name: The finite clopen subsets as a group of swaps
kind: general
concerns: {properties: [rigid, abelian-homeomorphism-group, torsion-homeomorphism-group], operators: [cofinite-point, sum]}
status: lean
lean: TopologyByExample.CofinitePoint.swapSupport_classification
---
## Statement

Suppose that $Y$ is infinite, [rigid](../properties/rigid.md) and covered
by finite clopen sets. Let $X=E(Y)$ be its
[cofinite-point extension](../operators/cofinite-point.md). For each
self-homeomorphism $h$ of $X\sqcup Y$, let $S(h)$ consist of those points
of $Y$ whose copy in $X$ is sent into the right summand. Then
$h\mapsto S(h)$ identifies the homeomorphism group of the sum with the
group of finite clopen subsets of $Y$ under symmetric difference.

## Proof

The extension $X$ is [rigid](cofinite-point-compact-rigid.md), so the
sum has [commuting homeomorphisms](sum-rigid-abelian.md). Each finite
clopen subset of $Y$ is also clopen in $X$, since its complement is
cofinite and has open trace on $Y$. Consequently the two copies of each
$y\in Y$ have [matching clopen neighbourhoods](sum-clopen-match.md).
They form [a complete orbit](abelian-clopen-orbit-pair.md). Thus every
homeomorphism fixes the added point and either interchanges or fixes the
two copies of each $y$.

The set $S(h)$ is clopen by continuity. Its complement in the left
summand is an open neighbourhood of the added point, so $S(h)$ is
finite. Conversely one can interchange the copies of any finite clopen
set and fix everything else, since the copies are disjoint and clopen
in the sum. The support determines the action uniquely, and composition
interchanges a pair precisely when exactly one of the two factors
interchanges it. $\blacksquare$
