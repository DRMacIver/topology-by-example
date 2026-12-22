---
name: Ultraconnected spaces are strongly connected
kind: implication
hypotheses: [ultraconnected]
conclusion: strongly-connected
status: lean
lean: TopologyByExample.UltraconnectedSpace.stronglyConnectedSpace
cross_ids:
  pi-base: [T000038, T000040, T000087, T000400, T000763]
---
## Statement

Every [ultraconnected](../properties/ultraconnected.md) space is
[strongly connected](../properties/strongly-connected.md): every continuous function from it
to $\mathbb{R}$ is constant.

## Proof

Let $X$ be ultraconnected, let $f : X \to \mathbb{R}$ be continuous, and let
$x, y \in X$. Choose $z \in \overline{\{x\}} \cap \overline{\{y\}}$. Every open set
containing $z$ meets $\{x\}$, that is, contains $x$. If $f(z) \ne f(x)$, the set
$f^{-1}(\mathbb{R} \setminus \{f(x)\})$ would be an open set containing $z$ but not
$x$. So $f(z) = f(x)$, and in the same way $f(z) = f(y)$. Hence $f(x) = f(y)$.
$\blacksquare$
