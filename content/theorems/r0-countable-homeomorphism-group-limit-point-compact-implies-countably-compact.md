---
name: "Limit point compactness with few homeomorphisms"
kind: implication
hypotheses: [r0, countable-homeomorphism-group, limit-point-compact]
conclusion: countably-compact
status: lean
lean: TopologyByExample.FibreRecognition.countablyCompact
---
## Statement

A [limit point compact](../properties/limit-point-compact.md)
[$R_0$](../properties/r0.md) space with a
[countable homeomorphism group](../properties/countable-homeomorphism-group.md)
is [countably compact](../properties/countably-compact.md).

## Proof

In an $R_0$ space a point that is not closed has an indistinguishable
partner. Only finitely many points have such partners, by the
[countability criterion](kolmogorov-quotient-countable-homeomorphisms.md).

Suppose a countable open cover admits no finite subcover. Enlarge each
successive member by the preceding ones and discard an initial segment so
that every member contains all the exceptional points. Choose a point
outside each successive member. The chosen set is infinite, since every
point is eventually covered. Each point of the space has a neighbourhood
meeting the chosen set in finitely many points. These are closed points,
so deleting all of them except possibly the centre gives a neighbourhood
witnessing that the centre is not a limit point. $\blacksquare$
