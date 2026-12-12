---
name: '$k_2$-Hausdorff spaces have unique sequential limits'
kind: implication
hypotheses: [k2-hausdorff]
conclusion: unique-sequential-limits
status: lean
lean: TopologyByExample.CompactTests.k2h_us
---
## Statement

$k_2$-Hausdorff spaces have unique sequential limits.

## Proof

Suppose a sequence has limits $x$ and $y$. Extend the sequence to
two continuous maps on the one-point compactification of the discrete
natural numbers by assigning $x$ and $y$ respectively at infinity. Their
coincidence set is closed and contains the dense set of natural numbers,
so $x=y$. $\blacksquare$
