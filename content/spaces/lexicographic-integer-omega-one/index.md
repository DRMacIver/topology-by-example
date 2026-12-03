---
name: Lexicographically ordered integer power over the countable ordinals
aliases: [lexicographic integer omega-one power]
cross_ids:
  pi-base: S000214
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LexicographicIntegerOmegaOne
  module: TopologyByExample.Spaces.LexicographicIntegerOmegaOne
forms:
  subject: the lexicographically ordered integer power over the countable ordinals
references:
  - {source: pi-base, locator: S000214}
---
## Definition

The underlying set is $\mathbb{Z}^{\omega_1}$, the set of functions from the countable ordinals to $\mathbb{Z}$. For distinct functions $f, g \in \mathbb{Z}^{\omega_1}$, write $f < g$ when $f(\alpha) < g(\alpha)$ at the least ordinal $\alpha < \omega_1$ with $f(\alpha) \ne g(\alpha)$. Equip $\mathbb{Z}^{\omega_1}$ with the order topology of this lexicographic linear order.

For each $x \in \mathbb{Z}^{\omega_1}$ and each countable ordinal $\alpha < \omega_1$, the *cylinder* of length $\alpha$ around $x$ is
$$
C_\alpha(x) = \{y \in \mathbb{Z}^{\omega_1} : y(\beta) = x(\beta) \text{ for all } \beta < \alpha\}.
$$

## Description

The cylinders $C_\alpha(x)$ form a clopen neighbourhood base at every point, so the space is [zero-dimensional](zero-dimensional.md). It is a [linearly orderable](linearly-orderable.md), [paracompact](paracompact.md) [Baire space](baire.md) in which [every compact subset is finite](anticompact.md), even though [no point is isolated](scattered.md) and [no point has a compact neighbourhood](weakly-locally-compact.md). It has [cardinality $2^{\aleph_1}$](results/cardinality.md), which equals $\mathfrak{c}$ [if and only if $2^{\aleph_1} = \mathfrak{c}$](results/continuum-cardinality.md).
