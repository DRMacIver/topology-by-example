---
name: Compact subsets in a marked coarsening
kind: general
concerns:
  properties: [compact, metrizable, coherent]
status: lean
lean: TopologyByExample.MarkedCoarsening.isCompact_iff
---
## Statement

For $X$ metrizable and $A\subseteq X$, let $X[A]$ retain exactly the old
open sets which miss $A$ or have countable complement. Then $X[A]$ and
$X$ have the same compact subsets.

## Proof

The identity $X\to X[A]$ is continuous and preserves closedness of
countable closed sets, since their complements are cocountable. A metrizable
space is sequential, has unique sequential limits, and has every countably
compact subset compact. The [compact subset criterion for
coarsenings](countable-closed-coarsening-compact-subsets.md) applies.
$\blacksquare$
