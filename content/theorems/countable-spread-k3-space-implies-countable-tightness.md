---
name: Countable tightness of $k_3$-spaces of countable spread
kind: implication
hypotheses: [countable-spread, k3-space]
conclusion: countable-tightness
status: lean
lean: TopologyByExample.CompactTests.tight_of_three_countableSpread
---
## Statement

Every [$k_3$-space](../properties/k3-space.md) of
[countable spread](../properties/countable-spread.md) has
[countable tightness](../properties/countable-tightness.md).

## Proof

Fix $A\subseteq X$ and let $B$ be the union of the closures of all
countable subsets of $A$. For a countable $C\subseteq B$ choose a
countable witness for each point of $C$. Their union is countable,
so $\overline C\subseteq B$.

Every compact Hausdorff subspace $K$ inherits countable spread. It
[has countable tightness](weakly-locally-compact-regular-countable-spread-implies-countable-tightness.md),
so every point of the closure of $B\cap K$ in $K$ belongs to the
closure of some countable subset of $B\cap K$. Hence $B\cap K$ is
closed in $K$. The $k_3$ property now gives closedness of $B$, and
thus $\overline A=B$. $\blacksquare$
