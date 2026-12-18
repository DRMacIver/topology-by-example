---
name: Connected separable linearly orderable spaces
kind: characterisation
hypotheses: [connected, separable, linearly-orderable]
spaces: [empty-space, one-point-space, unit-interval, half-open-interval, real-line]
status: lean
lean: TopologyByExample.Characterisations.connected_separable_lots
---
## Statement

Every [connected](../properties/connected.md), [separable](../properties/separable.md), [linearly orderable](../properties/linearly-orderable.md) space is homeomorphic to the [empty space](../spaces/empty-space/index.md), the [one-point space](../spaces/one-point-space/index.md), the [unit interval](../spaces/unit-interval/index.md), the [half-open interval](../spaces/half-open-interval/index.md), or the [real line](../spaces/real-line/index.md).

## Proof

If $X$ has at most one point, it is homeomorphic to $\emptyset$ or $\{\ast\}$. Otherwise $X$ is a nontrivial linear continuum (order-dense and Dedekind complete, by connectedness) with a countable dense subset $D$. The countable dense linear order $D$ without endpoints (ignoring at most the global minimum and maximum of $X$) is order-isomorphic to $\mathbb{Q}$ by Cantor's back-and-forth theorem, and extending this order-isomorphism by Dedekind cuts embeds $X$ homeomorphically onto a nontrivial order-convex subset $S \subseteq \mathbb{R}$. Depending on whether $S$ has a minimum and whether it has a maximum, $S$ is an interval of the form $[a, b]$, $[a, b)$ or $(a, b]$ (which are homeomorphic via reflection), or $(a, b)$ (possibly with infinite endpoints), hence homeomorphic to $[0, 1]$, $[0, 1)$, or $\mathbb{R}$. $\blacksquare$
