---
name: 'Continuous functions on the unit interval'
order: 35
status: lean
lean: TopologyByExample.Banach.unitInterval_continuousMap_homeomorph_realPower
---
## Statement

The space $C[0,1]$ of continuous real functions on $I$ with the supremum
norm $\lVert f\rVert_\infty=\max_{t\in I}|f(t)|$ is homeomorphic to
$\mathbb R^{\mathbb N}$.

## Proof

A Cauchy sequence in the supremum norm converges pointwise by completeness
of $\mathbb R$. The uniform Cauchy bound passes to the pointwise limit,
so the convergence is uniform and the limit is continuous. The monomials
$1,t,t^2,\dots$ are linearly independent, since a nonzero polynomial
has only finitely many roots.

For a countable dense set, take all functions linear on each of $n$
equal subintervals with rational values at the division points,
including the endpoints, for every positive integer $n$. Given $f$ and
$\varepsilon>0$, choose $n$ so that $f$ varies by less than
$\varepsilon/2$ on each subinterval, by uniform continuity. Approximate
its values at the division points to within $\varepsilon/2$. On each
subinterval the two chosen endpoint values are within $\varepsilon$
of $f$ at any point there, so their linear interpolation is too.
Apply the [Anderson–Kadec theorem](banach-spaces.md). $\blacksquare$
