---
name: Strongly connected completely regular spaces are indiscrete
kind: implication
hypotheses: [strongly-connected, completely-regular]
conclusion: indiscrete
status: lean
lean: TopologyByExample.indiscreteTopology_of_stronglyConnectedSpace_of_completelyRegularSpace
---
## Statement

Every [strongly connected](../properties/strongly-connected.md) space that is
[completely regular](../properties/completely-regular.md) is
[indiscrete](../properties/indiscrete.md).

## Proof

Let $X$ be strongly connected and completely regular. We first show that
$x \in \overline{\{y\}}$ for all $x, y \in X$. Otherwise there is a continuous
function $f : X \to [0, 1]$ with $f(x) = 0$ and $f = 1$ on the closed set
$\overline{\{y\}}$, in particular $f(y) = 1$. Followed by the inclusion of $[0, 1]$
in $\mathbb{R}$, it is a continuous real function on $X$ that is not constant,
contradicting strong connectedness.

A point $x$ lies in $\overline{\{y\}}$ exactly when every open set containing $x$
contains $y$. So every open set containing a point of $X$ contains every other
point, any two points lie in exactly the same open sets, and $X$ is indiscrete by
the equivalent form of [indiscreteness](../properties/indiscrete.md). $\blacksquare$
