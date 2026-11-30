---
name: 'A strongly connected, functionally Hausdorff space has at most one point'
kind: implication
hypotheses: [strongly-connected, functionally-hausdorff]
conclusion: subsingleton
status: lean
lean: TopologyByExample.subsingleton_of_stronglyConnectedSpace_of_functionallyHausdorffSpace
---
## Statement

Every [strongly connected](../properties/strongly-connected.md) space that is
[functionally Hausdorff](../properties/functionally-hausdorff.md)
[has at most one point](../properties/subsingleton.md).

## Proof

Let $X$ be strongly connected and functionally Hausdorff, and suppose that
$x, y \in X$ are distinct. There is a continuous function $f : X \to [0, 1]$ with
$f(x) = 0$ and $f(y) = 1$. Followed by the inclusion of $[0, 1]$ in $\mathbb{R}$,
it is a continuous real function on $X$ that is not constant, contradicting strong
connectedness. So any two points of $X$ are equal. $\blacksquare$
