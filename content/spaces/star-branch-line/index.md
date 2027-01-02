---
name: 'Lines of common limits with the full dichotomy but without the partial one or $\alpha_4$'
family: lines-of-common-limits
hypothesis: [small, full, not-partial, not-four]
witness:
  X: TopologyByExample.Alpha.TransversalStars.Point
  x: TopologyByExample.Alpha.TransversalStars.root
witness_proofs:
  full: TopologyByExample.Alpha.TransversalStars.fullAt
  not-partial: TopologyByExample.Alpha.TransversalStars.not_partialAt
  not-four: TopologyByExample.Alpha.TransversalStars.not_selects_four
example: 'the line of common limits of the space of stars and branches at its root'
example_name: 'the line of stars and branches'
hypothesis_phrase: '$X$ is countable and the full dichotomy holds at $x$ while the partial dichotomy and $\alpha_4$ fail there'
order: 2
construction: base
lean:
  module: TopologyByExample.Theorems.Transversal.Symmetric.Examples
forms:
  subject: 'a line of common limits with the full dichotomy but without the partial one or $\alpha_4$'
---
## Definition

Form the [line of common limits](../../families/lines-of-common-limits/index.md)
from a point $x$ of a countable space. At $x$ require the full
transversal dichotomy and the failure of both the partial dichotomy
and $\alpha_4$.

For example, use the root of the
[space of stars and branches](../star-branch-space/index.md).
This space [satisfies the full dichotomy](../star-branch-space/full-transversal-dichotomy.md).
For any thinning of the stars a branch gives a partial transversal
converging to the root. Yet no set converging there meets infinitely
many stars in infinite sets. These two facts
[disprove the partial dichotomy](../star-branch-space/partial-transversal-dichotomy.md).
The stars at one-letter words [witness failure of $\alpha_4$](../star-branch-space/alpha-4.md).

## Description

The line [has the full dichotomy](../../families/lines-of-common-limits/values/full-transversal-dichotomy.md)
and [fails the partial dichotomy](../../families/lines-of-common-limits/values/not-partial-transversal-dichotomy.md).
Every real point is the limit of the same injective sequence, so
[sequential limits need not be unique](../../families/lines-of-common-limits/values/not-unique-sequential-limits.md).
The line is nevertheless [sober](../../families/lines-of-common-limits/values/sober.md).
