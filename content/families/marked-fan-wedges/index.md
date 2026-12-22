---
name: Marked wedges of Knaster–Kuratowski fans
aliases: []
parameters: an index set $I$ and a choice of ordinary or ultrafilter convergence
conditions:
  - {id: uncountable, statement: '$I$ is uncountable', lean: Uncountable I}
  - {id: ordinary, statement: 'the marks converge ordinarily', lean: 'c = false'}
  - {id: ultrafilter, statement: 'the marks converge along a free ultrafilter', lean: 'c = true'}
  - {id: continuum, statement: '$|I|=\mathfrak c$', lean: 'Cardinal.mk I = Cardinal.continuum'}
  - {id: power, statement: '$|I|=2^{\mathfrak c}$', lean: 'Cardinal.mk I = 2 ^ Cardinal.continuum'}
  - {id: large, statement: '$|I|>2^{\mathfrak c}$', lean: '2 ^ Cardinal.continuum < Cardinal.mk I'}
lean:
  binders: "(I : Type) (c : Bool)"
  space: "TopologyByExample.MarkedFanWedge.Fans.Wedge I c"
  module: TopologyByExample.Spaces.MarkedFanWedge
forms:
  subject: a marked wedge of Knaster–Kuratowski fans
---
## Definition

Let $X$ be the [cofinite wedge of Knaster–Kuratowski fans](../fan-wedges/index.md)
indexed by $I$ together with one extra index. Choose a dispersion point
$x$ of $X$ and a second point $z≠x$. Identify the points $x$ of countably
many copies $X_n$ of $X$ to a single point $p$. In copy $n$ mark the
point $z_n$ corresponding to $z$.

Choose $F$ to be the cofinite filter on $\mathbb N$ for **ordinary
convergence**, or a fixed free ultrafilter on $\mathbb N$ for
**ultrafilter convergence**. A set $U$ is open if its trace on every
$X_n$ is open and, whenever $p∈U$, the set $\{n:z_n∈U\}$ belongs to $F$.

## Description

Both choices give [countable tightness](values/countable-tightness.md)
without the [Fréchet–Urysohn property](values/frechet-urysohn.md).
Ordinary convergence gives a [sequential space](values/sequential.md).
For the ultrafilter choice, the set of marks is
[sequentially closed but not closed](values/not-sequential.md).
