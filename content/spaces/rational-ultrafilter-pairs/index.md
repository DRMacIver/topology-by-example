---
name: Ultrafilter pairs over the rationals
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.UltrafilterPairs.Space TopologyByExample.UltrafilterPairs.rationals
  module: TopologyByExample.Spaces.UltrafilterPairExamples
forms:
  subject: the space of ultrafilter pairs over the rationals
---
## Definition

For each $r\in\mathbb R$ choose an ultrafilter $\mathcal U_r$ on
$\mathbb Q$ containing $V\cap\mathbb Q$ for every real neighbourhood
$V$ of $r$. Such an ultrafilter exists by density of $\mathbb Q$.
For $r\in\mathbb Q$ take the principal ultrafilter at $r$.

Take isolated points $d_q$ for $q\in\mathbb Q$. For each real
number $r$ adjoin a pair $P_r$ of indistinguishable points with
basic neighbourhoods
$$
P_r\cup\{d_q:q\in A\},\qquad A\in\mathcal U_r.
$$
Intersections at a pair correspond to finite intersections in its
ultrafilter. Together with the isolated singletons these sets
therefore form a basis.

## Description

Every subset of the [countable dense set](separable.md) of rational
points has open closure, giving [extremal disconnectedness](extremally-disconnected.md).
Yet the real labels give a continuous surjection onto the whole
[real line](projectively-rothberger.md).

Each point has a [countable neighbourhood](locally-countable.md).
The space is [σ-discrete](sigma-discrete.md),
[countably metacompact](countably-metacompact.md) and has a
[σ-locally finite network](sigma-locally-finite-network.md).

The isolated points are [dense](dense-isolated-points.md), and
[no point is closed](has-closed-point.md).
