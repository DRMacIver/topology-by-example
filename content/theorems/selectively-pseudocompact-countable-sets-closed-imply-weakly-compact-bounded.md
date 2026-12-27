---
name: 'Selections when countable sets are closed'
kind: implication
hypotheses: [countable-sets-closed, selectively-pseudocompact]
conclusion: weakly-compact-bounded
status: lean
lean: TopologyByExample.SelectivelyPseudocompactSpace.weaklyCompactBounded
---
## Statement

A [selectively pseudocompact](../properties/selectively-pseudocompact.md) space
in which [countable sets are closed](../properties/countable-sets-closed.md) is
[weakly compact-bounded](../properties/weakly-compact-bounded.md).

## Proof

Choose $x_n\in U_n$ with a cluster point $x$. All the chosen points
different from $x$ form a countable closed set. Its complement is a
neighbourhood of $x$ containing infinitely many terms of the sequence,
all equal to $x$. The compact set $\{x\}$ therefore meets $U_n$ for
infinitely many indices. $\blacksquare$
