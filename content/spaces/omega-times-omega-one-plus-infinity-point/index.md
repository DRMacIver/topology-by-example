---
name: '$\omega \times \omega_1$ with a point at infinity'
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint
  module: TopologyByExample.Spaces.OmegaTimesOmegaOneInfinityPoint
forms:
  subject: the space $\omega \times \omega_1$ with a point at infinity
---
## Definition

Let $\omega + 1$ and $A(\omega_1)$ be the one-point compactifications of the discrete spaces $\omega$
and $\omega_1$. The space is the subspace
$$(\omega \times \omega_1) \cup \{(\omega, \infty)\}$$
of the product $(\omega + 1) \times A(\omega_1)$, where $\omega$ and $\omega_1$ sit in their
compactifications as isolated points. Every point $(n, \alpha)$ with $n < \omega$ and
$\alpha < \omega_1$ is isolated, and the neighbourhoods of the remaining point
$\infty = (\omega, \infty)$ are the sets containing
$$\{\infty\} \cup \{(n, \alpha) : n \notin F,\ \alpha \notin G\}$$
for some finite sets $F \subseteq \omega$ and $G \subseteq \omega_1$.

## Description

The product $(\omega + 1) \times A(\omega_1)$ is compact Hausdorff, so the space is
[Hausdorff](t2.md). It is a subspace of a product of two Corson compact spaces, so it
[embeds in a topological group that is a W-space](embeds-in-w-group.md), and it is
[proximal](proximal.md). Every point except $\infty$ is isolated, so the space is
[monotonically normal](monotonically-normal.md) and
[hereditarily paracompact](hereditarily-paracompact.md). Since $\omega_1$ injects into the real
line, the map $(n, \alpha) \mapsto (\tfrac{1}{n+1}, \tfrac{g(\alpha)}{n+1})$, with $\infty \mapsto (0, 0)$
and $g : \omega_1 \to [-1, 1]$ injective, is a continuous injection into the plane, and the diagonal
is a [$G_\delta$-set](gdelta-diagonal.md).

The point $\infty$ has no countable neighbourhood base: countably many basic neighbourhoods
involve only countably many indices $\alpha$, and the neighbourhood that omits the points
$(n, \beta)$ for one further index $\beta$ contains none of them. So the space is
[not first countable](first-countable.md). Every dense set contains all the isolated points, which
are uncountably many, so the space is [not separable](separable.md). A compact neighbourhood of
$\infty$ would contain, for some $n$ and some finite $G$, the closed discrete infinite set
$\{(n, \alpha) : \alpha \notin G\}$, which is impossible, so the space is
[not locally compact](locally-compact.md).
