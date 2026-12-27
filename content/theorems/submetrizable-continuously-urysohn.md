---
name: 'A coarser metric gives continuous Urysohn separation'
kind: general
concerns:
  properties: [submetrizable]
status: lean
lean: TopologyByExample.UrysohnSeparators.strong_of_submetrizable
references:
  - source: hart-van-mill-simon-2014-recent-progress-iii
    locator: 'Gruenhage, Generalized metrizable spaces, Theorem 4.2(3), author copy p. 7'
    note: 'The last implication in the theorem.'
---
## Statement

Every [submetrizable space](../properties/submetrizable.md)
is [continuously Urysohn](continuously-urysohn-weakly.md).

## Proof

Take a metric $d$ inducing a coarser topology. Its disjoint
neighbourhoods separate any two distinct points in the original
topology too. For $p=(x,y)$ use
$F_p(z)=\min\{1,d(x,z)\}$. This is bounded and continuous in $z$,
vanishes at $x$ and is positive at $y$.
Changing $p$ to $(x',y')$ changes each value by at most $d(x,x')$
by the reverse triangle inequality. This gives continuity in the
uniform norm. $\blacksquare$
