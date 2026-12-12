---
name: Sum of finite-coordinate Rubin–Schori–Walsh sections
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: instance
  - condition: nontrivial
    status: lean
    lean: instance
    lean_proof: TopologyByExample.FiniteRSW.sum_nontrivial
lean:
  type: TopologyByExample.FiniteRSW.SumSpace
  module: TopologyByExample.Spaces.FiniteRSWProfile
forms:
  subject: the sum of finite-coordinate Rubin–Schori–Walsh sections
---
## Definition

For $N\geq 1$ let $R_N$ be the
[finite-coordinate section](../rsw-two-coordinate-section/index.md)
of the Rubin–Schori–Walsh space at level zero with $x_i=0$ for all
$i\geq N$. Take the topological sum
$$
\bigsqcup_{N=1}^{\infty} R_N.
$$
In particular the summands are disjoint open copies, even though the
original sections are nested.

## Description

The sum is [completely metrizable](completely-metrizable.md),
[separable](separable.md) and [totally separated](totally-separated.md).
It is [countable-dimensional](countable-dimensional.md) but
[not finite-dimensional](finite-dimensional.md).
