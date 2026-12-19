---
name: A Fréchet–Urysohn compactum with small images of its deleted square
kind: general
concerns:
  properties: [compact, t2, separable, metrizable, countable-chain-condition, frechet-urysohn, gdelta-diagonal]
status: lean
lean: TopologyByExample.DeletedSquare.frechet_example_space
references:
- source: qagt-v41n2-p75-tkachuk
  locator: Problems 75–77, p. 120
---
## Statement

There is a [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space $X$ failing
[separability](../properties/separable.md),
[metrizability](../properties/metrizable.md) and the
[countable chain condition](../properties/countable-chain-condition.md)
such that every continuous map from $\{(x,y)\in X^2:x\ne y\}$ to a
Hausdorff space with a [$G_\delta$ diagonal](../properties/gdelta-diagonal.md)
has countable range.

## Proof

We construct a [family meeting matchings](deleted-square-almost-disjoint.md)
on the reals whose members converge to distinct ordinary real limits.

Every uncountable matching of reals, viewed as a subset of the plane,
has a
[countable sample](matching-sample-closure.md) whose closure
contains an off-diagonal matching of size continuum.

List, in order type the initial ordinal of their cardinality, all
sequences in the plane whose range closure contains such a matching.
There are at most continuum many. At each stage choose a matched
limit pair in that closure avoiding, in both coordinates, all previous
limits and all coordinates of the current sequence. Fewer than
continuum many values are forbidden and each excludes at most two
pairs. Approximate this pair by a sequence from the current range.
Put its two coordinate ranges into the family.

Each range is infinite, since a finite range would be closed and contain
its forbidden limit. It converges cofinitely to its assigned limit.
Distinct limits give finite intersections. The countable subset
argument ensures that for any uncountable matching some stage used
only its pairs, as required.

In the resulting compactum label the isolated reals by themselves,
the added points of the family by their limits, and the final point
by $+\infty$. This map to the compact extended reals has finite fibres
and is continuous away from the final point. Hence the
[finite-fibre criterion](frechet-finite-fibres-exceptions.md) applies.
The isolated reals give uncountable cellularity and belong to
every dense set. Compactness and nonseparability rule out a metric. $\blacksquare$
