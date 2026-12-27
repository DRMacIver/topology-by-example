---
name: 'Taking roots along a complex path'
kind: general
concerns: {properties: [path-connected, simply-connected]}
status: lean
lean: TopologyByExample.exists_continuous_path_root
---
## Statement

Let $g:[0,1]\to\mathbb C$ be continuous, $n\ge 1$ an integer and
$z^n=g(0)$. There is a continuous $f:[0,1]\to\mathbb C$ with $f(0)=z$
and $f(t)^n=g(t)$ throughout.

## Proof

The components of $\{g\ne0\}$ are intervals. The
[continuous root theorem](continuous-roots-off-zero.md) therefore
gives a root $h$. When $g(0)=0$ we have $h(0)=z$. Otherwise
$z/h(0)$ is an $n$th root of unity, so take $f=(z/h(0))h$. $\blacksquare$
