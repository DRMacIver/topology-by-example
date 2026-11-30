---
name: Sequentially discrete Fréchet–Urysohn spaces are discrete
kind: implication
hypotheses: [sequentially-discrete, frechet-urysohn]
conclusion: discrete
status: lean
lean: TopologyByExample.SequentiallyDiscreteSpace.discreteTopology
cross_ids:
  pi-base: [T000184, T000416]
---
## Statement

Every [sequentially discrete](../properties/sequentially-discrete.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space is
[discrete](../properties/discrete.md).

## Proof

Let $X$ be such a space and $x \in X$. We show that $x$ is not in the closure of
$A = X \setminus \{x\}$, so that $A$ is closed and $\{x\}$ is open. If
$x \in \overline{A}$, then, $X$ being Fréchet–Urysohn, some sequence of points of
$A$ converges to $x$. Since $X$ is sequentially discrete, some term of that
sequence equals $x$, which is impossible as its terms lie in $A$. So every
singleton is open and $X$ is discrete. $\blacksquare$
