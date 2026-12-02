---
name: Equivalent small-fibre conditions for arc-likeness
kind: general
status: lean
lean: TopologyByExample.ArcLike.hasIntervalMaps_iff_fiber_diameter
references:
  - {source: nadler-continuum-theory, locator: "2.11–2.12, p. 24; 2.23, p. 27"}
---
## Statement

For a compact metric space $X$, the following conditions are equivalent.

1. For every $\varepsilon>0$ there is a continuous surjection $g:X\to I$
   such that $g(x)=g(y)$ implies $d_X(x,y)<\varepsilon$.
2. For every $\varepsilon>0$ there is a continuous surjection $g:X\to I$
   such that $\operatorname{diam}(g^{-1}(t))<\varepsilon$ for every $t\in I$.

A *nondegenerate arc-like continuum* is a nonempty compact connected
metric space with at least two points satisfying these conditions.

## Proof

*Strict diameter bounds give pairwise bounds.* Each fibre is compact and
bounded. The distance between two of its points is at most its diameter,
so the second condition implies the first.

*Pairwise bounds give strict diameter bounds at a larger scale.* Given
$\varepsilon>0$, apply the first condition with $\varepsilon/2$.
Taking the supremum of the pairwise distances in each fibre gives diameter
at most $\varepsilon/2$, which is less than $\varepsilon$.
$\blacksquare$
