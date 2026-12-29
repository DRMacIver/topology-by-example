---
name: F-space
aliases: []
role: main
cross_ids:
  pi-base: P000249
lean: TopologyByExample.FSpace X
lean_invariant: TopologyByExample.Homeomorph.fSpace_iff
forms:
  adjective: an F-space
  predicate: is an F-space
  negation: is not an F-space
  plural: are F-spaces
  plural_negation: are not F-spaces
---
## Definition

A *cozero set* of a space $X$ is a set of the form $\{x \in X : f(x) \ne 0\}$
for a continuous function $f : X \to \mathbb{R}$. A space $X$ is an **F-space**
if any two disjoint cozero sets of $X$ have disjoint closures.

## Motivation

F-spaces are defined through continuous real-valued functions: disjoint cozero sets must have disjoint closures. Every [basically disconnected](basically-disconnected.md) space is an F-space, and hence so is every [extremally disconnected](../theorems/extremally-disconnected-implies-f-space.md) one. The property limits convergence: a [functionally Hausdorff F-space is sequentially discrete](../theorems/functionally-hausdorff-f-space-implies-sequentially-discrete.md), so a metrizable F-space is [discrete](discrete.md).

In a [core-compact F-space of countable tightness](../theorems/core-compact-f-space-countable-tightness-closed-cozeros.md)
every cozero set is closed. The [rational interval levels over $\beta\mathbb N$](../spaces/rational-ultrafilter-levels/index.md)
form a core-compact F-space with a proper dense cozero set.

## Conventions

- Some authors also require an F-space to be
  [completely regular](completely-regular.md) and [T₁](t1.md); for
  [compact](compact.md) [Hausdorff](t2.md) spaces the two definitions coincide.
