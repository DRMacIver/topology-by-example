---
name: Ultrafilter tracks over the real line
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RealTracks.Space
  module: TopologyByExample.Spaces.RealTracks
forms:
  subject: the space of ultrafilter tracks over the real line
---
## Definition

Let $B=\mathbb N\cup\{p\}$ be the
[single ultrafilter space](../single-ultrafilter/index.md) for a free
ultrafilter on $\mathbb N$. Call each continuous map $t:B\to\mathbb R$
a *track*. Take a separate copy of $B$ for every track, with vertices
$v_{t,b}$ for $b\in B$. Add one further point $r_x$, called a root,
for each $x\in\mathbb R$.

A set $W$ is open when its trace on each copy of $B$ is open and
$$
v_{t,b}\in W\quad\Longrightarrow\quad r_{t(b)}\in W.
$$
These conditions are preserved by arbitrary unions and finite
intersections. Each root is isolated.

## Description

The roots form a dense discrete set. Nevertheless, the values of
a [continuous real function](results/functions.md) on the roots
vary continuously with the ordinary real parameter. The space is
[$\sigma$-connected](sigma-connected.md) and
[locally countable](locally-countable.md).
It is a [Baire](baire.md) [F-space](f-space.md) which
[fails separation by zero sets](zero-set-f-space.md) and
[admits an unbounded continuous real function](pseudocompact.md).
