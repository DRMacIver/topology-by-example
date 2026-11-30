---
name: A hyperconnected Hausdorff space has at most one point
kind: implication
hypotheses: [hyperconnected, t2]
conclusion: subsingleton
status: lean
lean: TopologyByExample.subsingleton_of_preirreducibleSpace_of_t2Space
---
## Statement

Every [hyperconnected](../properties/hyperconnected.md) space that is
[Hausdorff](../properties/t2.md) [has at most one point](../properties/subsingleton.md).

## Proof

Let $X$ be hyperconnected and Hausdorff, and suppose that $x, y \in X$ are distinct.
Then they have disjoint open neighbourhoods, which are two disjoint nonempty open
sets, contradicting hyperconnectedness. So any two points of $X$ are equal.
$\blacksquare$
