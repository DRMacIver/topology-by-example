---
name: Regular path connected locally injectively path connected spaces are injectively path connected
kind: implication
hypotheses: [regular, path-connected, locally-injectively-path-connected]
conclusion: injectively-path-connected
status: lean
lean: TopologyByExample.injectivelyPathConnectedSpace_of_regular_pathPreconnected_locally
---
## Statement

Every [regular](../properties/regular.md), [path connected](../properties/path-connected.md),
[locally injectively path connected](../properties/locally-injectively-path-connected.md) space is
[injectively path connected](../properties/injectively-path-connected.md).

## Proof

Let $X$ be a regular, path connected, locally injectively path connected space, and let
$x, y \in X$ be distinct points. Let $\pi : X \to Q$ be the Kolmogorov quotient of $X$,
obtained by identifying points that belong to the same open sets. The map $\pi$ is
continuous and surjective, and the topology of $X$ is the initial topology induced by
$\pi$.

*If $\pi(x) = \pi(y)$.* Choose an open injectively path connected neighbourhood $V$ of $x$.
Because $x$ and $y$ belong to the same open sets, $y \in V$. Since $V$ is injectively path connected,
there is an injective continuous map $\gamma : I \to V$ from $x$ to $y$; composing with
the inclusion $V \hookrightarrow X$ gives an injective continuous map $I \to X$ from $x$
to $y$.

*If $\pi(x) \ne \pi(y)$.* Since $X$ is regular, $Q$ is regular and T₀, hence Hausdorff.
Since $X$ is path connected and $\pi$ is continuous and surjective, $Q$ is path
connected. Therefore $Q$ is
[injectively path connected](hausdorff-path-connected-implies-injectively-path-connected.md), so there is an
injective continuous map $\bar{\gamma} : I \to Q$ with $\bar{\gamma}(0) = \pi(x)$ and
$\bar{\gamma}(1) = \pi(y)$. Define $\gamma : I \to X$ by setting $\gamma(0) = x$,
$\gamma(1) = y$, and choosing for each $t \in (0, 1)$ a point $\gamma(t) \in X$ with
$\pi(\gamma(t)) = \bar{\gamma}(t)$. Then $\pi \circ \gamma = \bar{\gamma}$. Because
the topology of $X$ is induced by $\pi$ and $\bar{\gamma}$ is continuous, $\gamma$ is
continuous. Because $\bar{\gamma} = \pi \circ \gamma$ is injective, $\gamma$ is
injective.

In both cases $x$ and $y$ are joined by an injective continuous map from $I$ to $X$, so
$X$ is injectively path connected. $\blacksquare$
