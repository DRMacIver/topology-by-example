---
name: 'All interior components are attracting'
status: lean
lean: TopologyByExample.interior_mandelbrotSet_eq_quadraticAttractors
order: 4
references:
  - {source: jaswal-mandelbrot-locally-connected, locator: 'whole preprint', note: 'Preprint with the original argument for local connectivity; not checked directly'}
  - {source: mlc-audit, locator: 'F 1.2–1.3 and later consequences', note: 'Density of hyperbolicity'}
  - {source: kurik-mandelbrot, locator: 'QchA, YzCp and PbTop', note: 'Multiplier charts, parameter puzzles and the tuning construction'}
---
## Statement

$U$ is exactly the set of parameters for which $f_c$ has an attracting periodic orbit.

## Proof

The proof takes as given the multiplier chart and multiplier boundary theorems, the
parameter puzzle theorem and the untuning theorem.

*From attraction to the interior.* The quadratic critical point is attracted to the
attracting cycle. The cycle persists under perturbation, with a trapping neighbourhood
that still captures an iterate of the critical point. Hence the parameter lies in $U$.
The multiplier chart theorem gives more. The chart fills the component of $U$ that
it meets, so a component containing one attracting parameter consists of such parameters.

*Finding an attracting parameter in each component.* A component $V$ of $U$ is open.
Choose $c\in V$ whose critical orbit has no repetitions. Indeed, for each $n>m$,
$f_c^n(0)=f_c^m(0)$ is a nonzero polynomial equation in $c$ by comparison of degrees.
Only countably many parameters are excluded.

Suppose every periodic cycle of $f_c$ repels. We show that $c$ lies on $\partial M$.

* If there is no renormalisation, the parameter puzzle theorem gives arbitrarily small
  open neighbourhoods whose boundaries meet $M$ in finite sets. This is impossible
  inside $U$. The boundary of a bounded open neighbourhood in the plane meets every
  ray from its centre.
* A finite sequence of renormalisations reduces to this case by straightening the
  last return map. The untuning theorem preserves the repelling condition and
  infinite critical orbit in this reduction. Each tuning takes centres to centres,
  by lifting a periodic critical orbit through the return map. As centres accumulate
  [exactly on the boundary](../../mandelbrot-boundary/results/centres.md), continuity
  and injectivity of each tuning preserve the boundary.
* With infinitely many renormalisations the
  [copies shrink](../../mandelbrot-set/results/shrinking.md). Each meets $\partial M$
  by the same preservation argument. Closedness of $\partial M$ puts $c$ there.

This contradicts $c\in V$. Thus some cycle has multiplier of modulus at most one.
The multiplier boundary theorem for quadratics places such a parameter in the closure
of an attracting component, including the case of a neutral multiplier. The open
set $V$ therefore meets the attracting locus. The chart argument now applies. $\blacksquare$
