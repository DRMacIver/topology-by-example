---
name: Joining points by injective paths through a cofinite point
kind: transfer
operator: cofinite-point
clauses:
  - [~arg1.injectively-path-connected, arg1.subsingleton, result.injectively-path-connected]
  - [~arg1.t2, ~arg1.locally-injectively-path-connected, arg1.has-isolated-point, result.injectively-path-connected]
status: lean
lean: TopologyByExample.CofinitePoint.injectively_of_locally
lean_proof: >-
  ⟨fun _ ↦ or_iff_not_imp_left.mpr (fun hn ↦ by
  have := not_subsingleton_iff_nontrivial.mp hn;
  exact TopologyByExample.CofinitePoint.injectively_of_injectively),
  fun _ _ ↦ or_iff_not_imp_left.mpr (fun hn ↦ TopologyByExample.CofinitePoint.injectively_of_locally hn)⟩
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md) $E(X)$ is
[injectively path connected](../properties/injectively-path-connected.md)
under either of the following hypotheses.

* $X$ is injectively path connected and has at least two points.
* $X$ is [Hausdorff](../properties/t2.md) and
  [locally injectively path connected](../properties/locally-injectively-path-connected.md)
  and has no [isolated point](../properties/has-isolated-point.md).

## Proof

Let $p$ be the new point. Given an injective path in $X$, change its
value at $1$ to $p$. The resulting map is still injective. It is continuous
at $1$ because it visits the finite complement of any neighbourhood of $p$
at only finitely many times. Continuity elsewhere is unchanged.

Under the first hypothesis every old point starts an injective path,
so this construction supplies all the missing paths.

Under the second hypothesis choose disjoint open neighbourhoods of two
distinct old points. Inside each neighbourhood the given point starts an
injective path, since it has an injectively path connected open
neighbourhood there containing another point. Change both endpoints at
time $1$ to $p$. The paths now meet only at $p$, so the first followed
by the reverse of the second is injective. The same construction with a
single path joins any old point to $p$. $\blacksquare$
