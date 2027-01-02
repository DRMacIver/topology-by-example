---
name: 'The transversal dichotomies are incomparable on sober symmetrizable spaces'
kind: general
concerns:
  properties: [alpha-2, alpha-3, alpha-4, full-transversal-dichotomy, partial-transversal-dichotomy, symmetrizable, t1, frechet-urysohn, sigma-compact, countable-network, sober, well-filtered, dense-isolated-points, has-countable-dispersion-set, cardinality-c, compact, coherent, unique-sequential-limits, t2, totally-path-disconnected]
  spaces: [tagged-level-space, star-branch-space]
status: lean
lean: TopologyByExample.Alpha.TransversalSymmetric.incomparable
---
## Statement

In the [class $\mathcal C$ specified by the properties of the line
of common limits](transversal-line-of-limits.md) there are spaces
$Y$ and $Z$ with the following properties.

* $Y$ has [$\alpha_3$](../properties/alpha-3.md) and the
  [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).
  It [fails $\alpha_2$](../properties/alpha-2.md) and
  [fails the full transversal dichotomy](../properties/full-transversal-dichotomy.md).
* $Z$ has the full transversal dichotomy. It
  [fails $\alpha_4$](../properties/alpha-4.md) and
  [fails the partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).

In particular both spaces are [sober](../properties/sober.md),
[symmetrizable](../properties/symmetrizable.md),
[σ-compact](../properties/sigma-compact.md) and
[Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

*Partial without full.* In the [tagged level space](../spaces/tagged-level-space/index.md)
the levels with the first tag
[witness failure of the full dichotomy](../spaces/tagged-level-space/full-transversal-dichotomy.md).
The columns with the second tag
[witness failure of $\alpha_2$](../spaces/tagged-level-space/alpha-2.md).
The space [has $\alpha_3$](../spaces/tagged-level-space/alpha-3.md),
which [implies the partial dichotomy](alpha-3-implies-partial-transversal-dichotomy.md).
Apply the [simultaneous symmetrizable test](transversal-symmetrizable-test.md)
to obtain $Y\in\mathcal C$ retaining all four conclusions.

*Full without partial.* The [space of stars and branches](../spaces/star-branch-space/index.md)
[satisfies the full dichotomy](../spaces/star-branch-space/full-transversal-dichotomy.md).
Following a branch through any thinning of the stars
[gives the obstruction to the partial dichotomy](../spaces/star-branch-space/partial-transversal-dichotomy.md).
The stars at the one-letter words already
[witness failure of $\alpha_4$](../spaces/star-branch-space/alpha-4.md).
Applying the same test gives $Z\in\mathcal C$ retaining these three
conclusions. $\blacksquare$
