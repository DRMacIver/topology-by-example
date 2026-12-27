---
name: "Bases in the double cofinite-point extension"
kind: transfer
operator: double-cofinite-point
clauses:
  - [~result.point-countable-base, arg1.point-countable-base]
  - [~arg1.point-countable-base, ~result.first-countable, result.point-countable-base]
  - [~result.sigma-disjoint-base, arg1.sigma-disjoint-base]
  - [~arg1.sigma-disjoint-base, ~result.first-countable, result.sigma-disjoint-base]
  - [~result.sigma-point-finite-base, arg1.sigma-point-finite-base]
  - [~arg1.sigma-point-finite-base, ~result.first-countable, result.sigma-point-finite-base]
  - [~result.point-finite-base, arg1.point-finite-base]
  - [~arg1.point-finite-base, ~result.alexandrov, result.point-finite-base]
  - [~result.second-countable, arg1.second-countable]
  - [~arg1.second-countable, ~result.first-countable, result.second-countable]
  - [~result.finitely-many-open-sets, arg1.finitely-many-open-sets]
  - [~arg1.finitely-many-open-sets, result.finitely-many-open-sets]
status: lean
lean: TopologyByExample.BasisMultiplicity.double_cofinite_point
---
## Statement

Let $Y$ be the [double cofinite-point extension](../operators/double-cofinite-point.md) of $X$.

* For each of [second countability](../properties/second-countable.md) and
  the existence of a [point-countable](../properties/point-countable-base.md),
  [σ-disjoint](../properties/sigma-disjoint-base.md) or
  [σ-point-finite](../properties/sigma-point-finite-base.md) base, the
  condition passes from $Y$ to $X$. The converse holds when $Y$ is
  [first countable](../properties/first-countable.md).
* A [point-finite base](../properties/point-finite-base.md) on $Y$
  gives one on $X$. The converse holds when $Y$ is
  [Alexandrov](../properties/alexandrov.md).
* The two spaces agree on having
  [finitely many open sets](../properties/finitely-many-open-sets.md).

## Proof

The copy of $X$ is open in $Y$ and its complement consists of two points.
Apply the [finite remainder criterion](finite-remainder-base-conditions.md). $\blacksquare$
