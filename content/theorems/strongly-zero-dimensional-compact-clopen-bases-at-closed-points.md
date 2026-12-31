---
name: Compact clopen bases from strong zero-dimensionality at closed points
kind: general
concerns:
  properties: [pseudonormal, t0, weakly-locally-compact, core-compact, strongly-zero-dimensional]
status: lean
lean: TopologyByExample.PseudonormalSpace.compact_clopen_nhds_of_stronglyZeroDimensional
---
## Statement

Suppose $X$ is a [pseudonormal](../properties/pseudonormal.md)
[$T_0$](../properties/t0.md) space which is
[strongly zero-dimensional](../properties/strongly-zero-dimensional.md)
and either [weakly locally compact](../properties/weakly-locally-compact.md)
or [core-compact](../properties/core-compact.md). Each closed point
has a neighbourhood base of compact clopen sets.

## Proof

Let $x$ be a closed point. First choose a compact closed neighbourhood
$K$ of $x$. In the core-compact case this follows by
[shrinking a neighbourhood of $x$](core-compact-pseudonormal-closed-point-implies-not-nowhere-locally-compact.md).
In the weakly locally compact case, take a compact neighbourhood $L$
of $x$. By pseudonormality, $\{x\}$ and $X\setminus\operatorname{int}L$
have disjoint open neighbourhoods. The closure of the first lies in
$L$, so it serves as $K$.

Given an open neighbourhood $U$ of $x$, choose a
[continuous real function](closed-point-bumps-pseudonormal.md) $f$
with $f(x)=1$ vanishing outside $U\cap\operatorname{int}K$. Its fibres
at $1$ and $0$ are disjoint zero sets. Hence there is a clopen set
$H$ containing the first fibre and missing the second. Then
$x\in H\subseteq U\cap K$, and $H$ is compact as a closed subset of $K$.
$\blacksquare$
