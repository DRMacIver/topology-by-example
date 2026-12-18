---
name: "Rational tangent disc topology"
aliases: [metrizable tangent disc topology]
cross_ids:
  steen-seebach: [83]
  pi-base: S000075
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.RationalTangentDisc"
  module: TopologyByExample.Spaces.RationalTangentDisc
references:
  - {source: steen-seebach-2e, locator: "Example 83", note: "defined for any countable set of points of the axis; here the rational points"}
forms:
  subject: the rational tangent disc topology
---
## Definition

Let $H = \{(x, y) \in \mathbb{R}^2 : y > 0\}$ be the open upper half-plane. For $x \in \mathbb{R}$ and
$r > 0$ let
$$D_r(x) = \{(a, b) \in \mathbb{R}^2 : (a - x)^2 + b^2 < 2rb\},$$
the open disc of radius $r$ centred at $(x, r)$, which lies in $H$ and is tangent to the $x$-axis at
$(x, 0)$.

The **rational tangent disc topology** is the set
$$X = H \cup \{(q, 0) : q \in \mathbb{Q}\}$$
with the subspace topology from the [Niemytzki plane](../niemytzki-plane/index.md). Explicitly, a
point of $H$ has its Euclidean neighbourhoods, and the sets $\{(q, 0)\} \cup D_r(q)$, $r > 0$, form a
neighbourhood base at a point $(q, 0)$, $q \in \mathbb{Q}$: these sets lie in $X$, and they form a
neighbourhood base at $(q, 0)$ in the Niemytzki plane.

## Description

Of the points of the axis, $X$ keeps only the countably many rational ones, and it is
[completely metrizable](completely-metrizable.md), although it is
[a dense subspace](results/dense-subspace.md) of the
[Niemytzki plane](../niemytzki-plane/index.md), which is
[not normal](../../theorems/jones-lemma-implies-not-normal.md). It is
[σ-compact](sigma-compact.md), [path connected](path-connected.md) and
[locally injectively path connected](locally-injectively-path-connected.md), but
[no point of the axis has a compact neighbourhood](weakly-locally-compact.md).
