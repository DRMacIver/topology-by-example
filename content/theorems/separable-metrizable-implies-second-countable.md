---
name: Separable metrizable spaces are second countable
kind: implication
hypotheses: [metrizable, separable]
conclusion: second-countable
axioms: []
status: lean
lean: UniformSpace.secondCountable_of_separable
lean_proof: "letI := TopologicalSpace.pseudoMetrizableSpaceUniformity X; haveI := TopologicalSpace.pseudoMetrizableSpaceUniformity_countably_generated X; UniformSpace.secondCountable_of_separable X"
cross_ids:
  pi-base: [T000020, T000021, T000062, T000129, T000264]
  mathlib: UniformSpace.secondCountable_of_separable
---
## Statement

Every separable metrizable space is second countable.

## Proof

Let $d$ be a metric inducing the topology and $D$ a countable dense set. The
family $\mathcal{B} = \{B(p, 1/n) : p \in D,\ n \ge 1\}$ is countable and
consists of open sets. It is a base: let $U$ be open and $x \in U$; choose $n$
with $B(x, 2/n) \subseteq U$, and, $D$ being dense, a point
$p \in D \cap B(x, 1/n)$. Then $x \in B(p, 1/n)$, and for
$y \in B(p, 1/n)$ we have $d(x, y) \le d(x, p) + d(p, y) < 2/n$, so
$B(p, 1/n) \subseteq B(x, 2/n) \subseteq U$. $\blacksquare$

## Lean

Mathlib proves this for uniform spaces with a countably generated uniformity
(`UniformSpace.secondCountable_of_separable`). Instance search does not find
it from the `Prop`-valued classes `MetrizableSpace` and `SeparableSpace`: the
uniformity has to be installed by hand, as `lean_proof` does (this is recorded
in the Mathlib crosswalk's `implications.yaml`).
