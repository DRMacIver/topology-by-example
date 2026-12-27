---
value: true
status: lean
lean: TopologyByExample.locallyConnectedSpace_mandelbrotSet
references:
  - {source: jaswal-mandelbrot-locally-connected, locator: 'whole preprint', note: 'Preprint with the original argument for local connectivity; not checked directly'}
  - {source: mlc-audit, locator: 'F 1.1 and F 4.3', note: 'The case division for local connectivity in the audit of Manvir Jaswal’s papers'}
  - {source: kurik-mandelbrot, locator: 'Main, Shrink, LyTop2 and BdE', note: 'Tuning estimates, puzzle results and the wave argument for bounded satellite type'}
---
## Proof

The proof uses two results on parameter puzzles without proving them here. These are
the fibre theorem for nested copies and the theorem of Yoccoz on finitely
renormalisable parameters.

Work first with connected neighbourhoods that need not be open. It suffices to find
arbitrarily small ones at every point. Indeed, every component of a relatively open set
will then be a neighbourhood of each of its points, hence open.

*Infinite renormalisation.* A parameter is *infinitely renormalisable* if it belongs to
an infinite nest of proper copies obtained by successively applying prime tunings.
For such a parameter the [shrinking theorem](results/shrinking.md) makes the intersection
of the nest a singleton. The parameter fibre theorem for nested copies says that if no
other parameter belongs to the same nest, the given parameter has arbitrarily small
connected neighbourhoods in $M$. This step controls the parts of $M$ outside each copy,
which need not itself be a neighbourhood.

*Finite renormalisation.* The finite renormalisation theorem of Yoccoz, in its parameter
puzzle form with the transfer from dynamical to parameter pieces, gives the same
neighbourhood conclusion for finitely renormalisable parameters outside a countable
exceptional set. The exceptional set may be retained through this step.

*Removal of the exceptions.* In a compact connected metric space, failure of this
neighbourhood condition at a point forces a nondegenerate continuum of failures.
To see the obstruction, take a closed ball about the point whose component there is
not a neighbourhood. Infinitely many distinct components of the ball approach the
point, and each meets the bounding sphere by boundary bumping. One can start with
a ball whose radius is strictly smaller than the distance to the complement of the
offending open neighbourhood. A Hausdorff limit of a subsequence of these components
is a continuum meeting the centre and the sphere. At any point of the limit strictly
inside the ball, a connected neighbourhood inside the ball would meet distinct
components, which is impossible. The distance from the centre takes every intermediate
value on the limit. There are uncountably many failures.
Moreover the component of the centre in the intersection of this limit with the closed
ball of half the radius meets the smaller sphere by boundary bumping. This gives the
nondegenerate continuum of failures.

Here [compactness](compact.md) and [connectedness](connected.md) apply, and the first
two cases leave at most countably many failures. Hence there are none. $\blacksquare$
