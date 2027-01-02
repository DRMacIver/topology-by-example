---
name: 'Realising the eleven profiles on almost discrete spaces and on symmetrizable spaces'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, full-transversal-dichotomy, partial-transversal-dichotomy, countably-infinite, t2, almost-discrete, frechet-urysohn, symmetrizable, t1, sigma-compact, countable-network, sober, well-filtered, dense-isolated-points, has-countable-dispersion-set, cardinality-c, compact, coherent, unique-sequential-limits, totally-path-disconnected]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Transversal.Profile.models
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
Each of the [eleven assignments](transversal-eleven-profiles.md)
to [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md),
[$\alpha_4$](../properties/alpha-4.md) and the
[full](../properties/full-transversal-dichotomy.md) and
[partial](../properties/partial-transversal-dichotomy.md) transversal
dichotomies is realised globally by a space in each of the
following two classes.

* Hausdorff [almost discrete](../properties/almost-discrete.md)
  [Fréchet–Urysohn](../properties/frechet-urysohn.md) spaces on
  $\mathbb N$.
* Spaces satisfying [all the conditions defining $\mathcal C$](transversal-line-of-limits.md).
  In particular they are noncompact [symmetrizable](../properties/symmetrizable.md)
  [Fréchet–Urysohn](../properties/frechet-urysohn.md) spaces that
  are [sober](../properties/sober.md) and
  [σ-compact](../properties/sigma-compact.md), with a
  [countable network](../properties/countable-network.md).

## Proof

Fix an assignment from the table. By the
[criterion for prescribing the seven conditions](transversal-profile-criterion.md),
$\mathfrak p=\mathfrak c$ gives a point $x$ of some space $X$
realising it. We transfer the local conditions to whole spaces.

*The almost discrete space.* Apply the construction in the
[countable model theorem](transversal-countable-model.md) starting
at $x$. If some countably infinite set converges to $x$, adjoin it
to the [countable set preserving all seven conditions](transversal-countable-support.md)
and take the subspace topology. If there is no such set, all seven
conditions hold vacuously. In that case start instead with $0$
in the indiscrete space on $\mathbb N$, where the union of the
input sets solves each selection problem.

In either case we have a countably infinite space with a point
$a$ realising the assignment and an infinite set converging to
$a$. Isolate every other point. Declare a set containing $a$ open
exactly when it contains almost all of each set originally
converging to $a$. As in the countable model theorem, this gives
a Hausdorff almost discrete Fréchet–Urysohn topology and preserves
exactly the converging sets at $a$. Consequently it preserves
all seven local conditions there. Every isolated point satisfies
all seven, so the assignment now holds globally. Transport the
topology along a bijection with $\mathbb N$.

*The symmetrizable space.* Apply the
[simultaneous symmetrizable test](transversal-symmetrizable-test.md)
to the space just obtained. It gives a member of $\mathcal C$
agreeing with that space on all seven properties. $\blacksquare$

No further assignment can occur globally, even without the cardinal
hypothesis. Indeed, [the seven global truth values of any space
occur together at one point](transversal-profile-point.md).
The [upper bound of eleven](transversal-eleven-profiles.md)
therefore applies to whole spaces as well. $\blacksquare$
