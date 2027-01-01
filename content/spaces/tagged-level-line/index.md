---
name: 'Lines of common limits with $\alpha_3$ but without $\alpha_2$ or the full dichotomy'
family: lines-of-common-limits
hypothesis: [small, three, not-two, not-full]
witness:
  X: TopologyByExample.TaggedLevels.Space
  x: TopologyByExample.TaggedLevels.Space.origin
witness_proofs:
  small: 'inferInstanceAs (Countable ℕ)'
  three: 'TopologyByExample.TaggedLevels.Space.alpha_three.out _'
  not-two: TopologyByExample.TaggedLevels.Space.obstructions.2
  not-full: TopologyByExample.TaggedLevels.Space.obstructions.1
example: 'the line of common limits of the tagged level space at zero'
example_name: 'the tagged level line'
hypothesis_phrase: '$X$ is countable and $\alpha_3$ holds at $x$ while $\alpha_2$ and the full dichotomy fail there'
order: 1
construction: base
lean:
  module: TopologyByExample.Theorems.Transversal.Symmetric.Examples
forms:
  subject: 'a line of common limits with $\alpha_3$ but without $\alpha_2$ or the full dichotomy'
---
## Definition

Form the [line of common limits](../../families/lines-of-common-limits/index.md)
from a point $x$ of a countable space. At $x$ require $\alpha_3$
and the failure of both $\alpha_2$ and the full transversal dichotomy.

For example, use the point $0$ of the
[tagged level space](../tagged-level-space/index.md). The first tag
[witnesses failure of the full dichotomy](../tagged-level-space/full-transversal-dichotomy.md)
and the second [witnesses failure of $\alpha_2$](../tagged-level-space/alpha-2.md)
at that point. The space [has $\alpha_3$](../tagged-level-space/alpha-3.md).

## Description

The line [has $\alpha_3$](../../families/lines-of-common-limits/values/alpha-3.md),
hence the [partial transversal dichotomy](../../theorems/alpha-3-implies-partial-transversal-dichotomy.md).
It [fails the full dichotomy](../../families/lines-of-common-limits/values/not-full-transversal-dichotomy.md)
despite being [symmetrizable](../../families/lines-of-common-limits/values/symmetrizable.md)
and [Fréchet–Urysohn](../../families/lines-of-common-limits/values/frechet-urysohn.md).
