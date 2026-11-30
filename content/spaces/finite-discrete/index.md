---
name: "Finite discrete space with at least two points"
aliases: [two-point discrete space, finite discrete space, discrete topology on a finite set]
family: discrete-spaces
hypothesis: [finite, nontrivial]
hypothesis_phrase: "$X$ is finite with at least two points"
order: 0
witness: {X: "Bool"}
example: "the two-point set $\\{0, 1\\}$"
example_name: "the two-point discrete space"
cross_ids:
  steen-seebach: [1]
  pi-base: [S000001, S000189]
construction: base
forms:
  subject: the finite discrete space with at least two points
---
## Definition

A finite set $X$ with at least two points, with the discrete topology, in which every
subset is open; for instance the two-point set $\{0, 1\}$. Two such spaces are
homeomorphic exactly when they have the same number of points.

## Description

The space is [finite](../../families/discrete-spaces/values/finite.md), so it is
compact, since [finite spaces are compact](../../theorems/finite-implies-compact.md),
and it is [metrizable](../../theorems/discrete-implies-metrizable.md). Since it
[has at least two points](../../families/discrete-spaces/values/nontrivial.md), it is
not connected, because
[connected discrete spaces have at most one point](../../theorems/discrete-connected-implies-subsingleton.md).

The two-point discrete space $\{0, 1\}$ is the space of truth values: the continuous
maps from a space $Y$ to it are exactly the indicator functions of the sets that are both
open and closed in $Y$, since a map $f \colon Y \to \{0, 1\}$ is continuous exactly when
$f^{-1}(1)$ and its complement $f^{-1}(0)$ are open. Its countable power is the [Cantor set](../cantor-set/index.md).
