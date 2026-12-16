---
name: Countable ordinal spaces
aliases: [ordinal spaces, 'ordinal space $[0, \alpha)$', 'open ordinal space $[0, \Gamma)$', 'closed ordinal space $[0, \Gamma]$']
parameters: 'an ordinal $\alpha$'
conditions:
  - id: countable
    statement: '$\alpha$ is countable'
    lean: Countable (Set.Iio α)
    property: countable
  - id: above-omega
    statement: '$\alpha > \omega$'
    lean: Ordinal.omega0 < α
  - id: limit
    statement: '$\alpha$ is a limit ordinal'
    lean: (Order.IsSuccLimit α)
  - id: successor
    statement: '$\alpha$ is not a limit ordinal'
    lean: ¬Order.IsSuccLimit α
lean:
  binders: "(α : Ordinal.{0})"
  space: Set.Iio α
  module: TopologyByExample.Theorems.OrderAndOrdinal.Bundle02
references:
  - {source: steen-seebach-2e, locator: "Examples 40-41", note: 'as the open and closed ordinal spaces $[0, \Gamma)$ and $[0, \Gamma]$ for countable $\Gamma$'}
forms:
  subject: an ordinal space
---
## Definition

Let $\alpha$ be an ordinal. The **ordinal space** $[0, \alpha)$ is the set of ordinals $s < \alpha$
with the order topology of the well order $<$, with subbase the rays $\{s : s < \beta\}$ and
$\{s : s > \beta\}$. An ordinal is a *limit ordinal* if it is neither $0$ nor of the form
$\beta + 1$. When $\alpha = \beta + 1$ is not a limit, $[0, \alpha)$ is the set $[0, \beta]$ of
ordinals at most $\beta$, so the spaces $[0, \alpha)$ include the closed ordinal spaces
$[0, \beta]$.

For $s < \alpha$ the set $[0, s] = \{t : t \le s\}$ is open: it is the ray $\{t : t < s + 1\}$ when
$s + 1 < \alpha$, and the whole space otherwise.

## Description

Every ordinal space is [linearly orderable](values/linearly-orderable.md),
[scattered](values/scattered.md) and [weakly locally compact](values/weakly-locally-compact.md).
Whether $\alpha$ is a limit ordinal decides compactness: the space is
[compact](values/compact.md) when $\alpha$ is not a limit ordinal and
[not compact](values/not-compact.md) when it is. When $\alpha > \omega$ the point $\omega$ is not
isolated, so the space is [not discrete](values/not-discrete.md).

The two spaces recorded here are the countable ordinals $\alpha > \omega$ that are limits, with
the example $[0, \omega \cdot 2)$, and those that are not, with the example $[0, \omega]$. The
space $[0, \omega]$ is [the countable Fort space](../fort-spaces/results/omega-plus-one.md).
