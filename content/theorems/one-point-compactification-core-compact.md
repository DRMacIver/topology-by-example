---
name: Core-compactness and the one-point compactification
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.core-compact, arg1.core-compact]
  - [~arg1.compact, ~arg1.core-compact, result.core-compact]
  - [~arg1.kc-space, ~arg1.core-compact, result.core-compact]
status: lean
lean: TopologyByExample.coreCompactSpace_of_onePoint
lean_proof: >-
  ⟨TopologyByExample.coreCompactSpace_of_onePoint,
  fun _ _ ↦ TopologyByExample.coreCompactSpace_onePoint_of_compact,
  fun _ _ ↦ TopologyByExample.coreCompactSpace_onePoint_of_kc⟩
---
## Statement

If the [one-point compactification](../operators/one-point-compactification.md)
$X^*$ is [core-compact](../properties/core-compact.md), then $X$ is
core-compact. The converse holds when $X$ is [compact](../properties/compact.md)
or a [KC space](../properties/kc-space.md).

## Proof

Since $X$ is open in $X^*$, every open set of $X$ and every open
cover of it are also open in $X^*$. A neighbourhood way below such
an open set in $X^*$ therefore works in $X$ as well.

Conversely, suppose $X$ is core-compact. At points of $X$ we can
restrict an open set and its covers to $X$ and use core-compactness
there. For an open neighbourhood $U$ of $\infty$, its complement
$K$ is closed and compact in $X$. We claim that $K$ lies in the
interior of a closed compact subset $L$ of $X$.

If $X$ is compact, take $L=X$. If $X$ is KC, it is
[well-filtered](kc-implies-well-filtered.md) and therefore
[locally compact](well-filtered-core-compact-implies-locally-compact.md).
Cover $K$ by the interiors of compact neighbourhoods and take $L$
to be the union of finitely many of these neighbourhoods whose
interiors cover $K$. It is compact and hence closed by the KC property.

Now $X^*\setminus L$ is open and contains $\infty$. It lies in
$X^*\setminus\operatorname{int}_X L$, a closed subset of the
[compact space $X^*$](one-point-compactification-compact.md) contained
in $U$. Thus $X^*\setminus L\ll U$. $\blacksquare$
