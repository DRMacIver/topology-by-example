---
name: Normal strongly connected spaces are ultraconnected
kind: implication
hypotheses: [normal, strongly-connected]
conclusion: ultraconnected
status: lean
lean: TopologyByExample.ultraconnectedSpace_of_normalSpace_of_stronglyConnectedSpace
cross_ids:
  pi-base: [T000079, T000696, T000697, T000766, T000769]
---
## Statement

Every [normal](../properties/normal.md) space that is
[strongly connected](../properties/strongly-connected.md) is
[ultraconnected](../properties/ultraconnected.md).

## Proof

Let $X$ be normal and strongly connected, let $x, y \in X$, and suppose that the
closed sets $\overline{\{x\}}$ and $\overline{\{y\}}$ are disjoint. By
[Urysohn's lemma](urysohns-lemma.md) there is a continuous function
$f : X \to \mathbb{R}$ that is $0$ on $\overline{\{x\}}$ and $1$ on
$\overline{\{y\}}$. Then $f(x) = 0 \ne 1 = f(y)$, so $f$ is not constant,
contradicting strong connectedness. So the closures of any two points meet.
$\blacksquare$
