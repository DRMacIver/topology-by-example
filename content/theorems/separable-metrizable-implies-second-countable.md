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

Let $d$ be a metric inducing the topology of $X$, and let $D$ be a countable
dense subset. The family $\mathcal{B} = \{B(p, 1/n) : p \in D,\ n \ge 1\}$ is
countable and consists of open sets. We show that it is a base. Let $U$ be open
and $x \in U$. Choose $n \ge 1$ with $B(x, 2/n) \subseteq U$, and, since $D$ is
dense, a point $p \in D \cap B(x, 1/n)$. Then $x \in B(p, 1/n)$. Moreover, every
$y \in B(p, 1/n)$ satisfies $d(x, y) \le d(x, p) + d(p, y) < 2/n$, so
$B(p, 1/n) \subseteq B(x, 2/n) \subseteq U$. $\blacksquare$
