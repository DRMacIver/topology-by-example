---
name: 'Stone–Čech compactification of $\mathbb{N}$ with an open point over two ultrafilters'
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BetaNWithOpenPoint
  module: TopologyByExample.Spaces.BetaNWithOpenPointOverTwoUltrafilters
forms:
  subject: 'the Stone–Čech compactification of $\mathbb{N}$ with an open point over two ultrafilters'
---
## Definition

Fix two non-principal ultrafilters $p$ and $q$ on $\mathbb{N}$ such that the set of even numbers belongs to $p$ and the set of odd numbers belongs to $q$. Let $X$ be the [Stone–Čech compactification of the natural numbers](../stone-cech-naturals/index.md) $\beta\mathbb{N}$ with one further point $r$. A set $O \subseteq X$ is open if and only if $O \cap \beta\mathbb{N}$ is open in $\beta\mathbb{N}$ and $r \in O$ whenever $p \in O$ or $q \in O$. These sets form a topology, since the conditions are preserved by unions and finite intersections. The subspace $\beta\mathbb{N}$ keeps its own topology, the point $r$ is isolated, and every neighbourhood of $p$ and every neighbourhood of $q$ contains $r$.

## Description

The space is the union of the compact set $\beta\mathbb{N}$ and the single point $r$, so it is [compact](compact.md). It is [T₀](t0.md): two points of $\beta\mathbb{N}$ are separated by an open set of $\beta\mathbb{N}$ together with $r$ when needed, and $\{r\}$ is open and separates $r$ from the other points. It is [not T₁](t1.md), since the complement of $\{r\}$ is not open.

Every continuous real function $h$ on $X$ has $h(p) = h(r) = h(q)$, because every neighbourhood of $p$ or of $q$ contains $r$. The set of even numbers and the set of odd numbers are each the set of principal ultrafilters in the non-vanishing set of a continuous function that is $1/(n+1)$ at the principal ultrafilter of $n$ in the set, and $0$ elsewhere and at $r$; this function vanishes at every non-principal ultrafilter. These two cozero sets are disjoint, but no continuous function can be $0$ near the first and $1$ near the second, so no disjoint zero sets contain them: the space is [not an F-space in the zero-set sense](zero-set-f-space.md). Nevertheless disjoint cozero sets have disjoint closures, because the trace on $\beta\mathbb{N}$ of a cozero set is a cozero set of the extremally disconnected space $\beta\mathbb{N}$ and $r$ is an isolated point: the space is an [F-space](f-space.md).
