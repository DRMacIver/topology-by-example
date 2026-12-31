---
name: 'Locally ccc monotonically normal spaces have countable tightness'
kind: implication
hypotheses: [monotonically-normal, locally-ccc]
conclusion: countable-tightness
status: lean
lean: TopologyByExample.AlphaMonotone.countablyTight
---
## Statement

Every [locally ccc](../properties/locally-ccc.md)
[monotonically normal](../properties/monotonically-normal.md)
space has [countable tightness](../properties/countable-tightness.md).

## Proof

Suppose $x\in\overline A$. Take a neighbourhood $U$ of $x$
satisfying the countable chain condition. The subspace $U$ is
[monotonically normal](subspace-monotonically-normal.md), so has
[countable tightness](monotonically-normal-ccc-imply-countable-tightness.md).
Every neighbourhood of $x$ in $U$ is a neighbourhood in the whole
space, so $x$ belongs to the closure in $U$ of $A\cap U$. Take a
countable $B\subseteq A\cap U$ whose closure in $U$ contains $x$.
Then $x\in\overline B$ in the whole space. $\blacksquare$
