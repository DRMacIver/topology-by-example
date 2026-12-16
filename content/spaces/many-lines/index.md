---
name: Large sum of lines with finitely many origins
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: TopologyByExample.ManyLines.nontrivial.to_nonempty}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: TopologyByExample.ManyLines.nontrivial}
lean:
  type: TopologyByExample.ManyLines.Space
  module: TopologyByExample.Spaces.RealAndMetric.Bundle13
forms:
  subject: the large sum of lines with finitely many origins
---
## Definition

For each $A\subseteq\mathcal P(\mathbb R)$ and $n\in\mathbb N$ take
a [line with $n+1$ origins](../../families/lines-with-origins/index.md).
Form the [disjoint sum](../../operators/sum.md) of these lines, so a set
is open exactly when its intersection with each line is open there.

## Description

This [locally $1$-Euclidean](locally-one-euclidean.md) space has
[infinitely many homeomorphism orbits](finitely-many-orbits.md).
Every [dense set](results/dense.md) has cardinality greater than
$2^{\mathfrak c}$.
