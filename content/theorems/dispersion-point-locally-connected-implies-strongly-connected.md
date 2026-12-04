---
name: Locally connected spaces with a dispersion point are strongly connected
kind: implication
hypotheses: [has-dispersion-point, locally-connected]
conclusion: strongly-connected
status: lean
lean: TopologyByExample.stronglyConnectedSpace_of_hasDispersionPoint_locallyConnected
---
## Statement

Every [locally connected](../properties/locally-connected.md) space that
[has a dispersion point](../properties/has-dispersion-point.md) is
[strongly connected](../properties/strongly-connected.md).

## Proof

Let $X$ be a locally connected space with a dispersion point $p \in X$, and let
$f : X \to \mathbb{R}$ be continuous. As shown in the proof that $X$ is
[path connected](dispersion-point-locally-connected-implies-path-connected.md), every point
$z \in X$ satisfies either $p \in \overline{\{z\}}$ or $z \in \overline{\{p\}}$. In the first case
continuity gives $f(p) \in \overline{\{f(z)\}} = \{f(z)\}$, and in the second case
$f(z) \in \overline{\{f(p)\}} = \{f(p)\}$, since singletons in $\mathbb{R}$ are closed. Thus
$f(z) = f(p)$ for all $z \in X$, so $f$ is constant. $\blacksquare$
