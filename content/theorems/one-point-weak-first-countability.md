---
name: 'Weak first countability, countable extent and hemicompactness at infinity'
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.weakly-first-countable, arg1.weakly-first-countable]
  - [~arg1.weakly-first-countable, ~arg1.hemicompact, result.weakly-first-countable]
  - [~result.weakly-first-countable, arg1.countable-extent]
status: lean
lean: TopologyByExample.OnePointTests.weak_iff
lean_proof: >-
  ⟨fun h ↦ @TopologyByExample.OnePointTests.weak_base_of_onePoint X t h,
  fun h k ↦ @TopologyByExample.OnePointTests.weak_of_hemi X t h k,
  fun h ↦ @TopologyByExample.OnePointTests.extent_of_weak X t h⟩
---
## Statement

If the [one-point compactification](../operators/one-point-compactification.md)
$X^*$ is [weakly first countable](../properties/weakly-first-countable.md),
then $X$ is weakly first countable and has
[countable extent](../properties/countable-extent.md).

Conversely, if $X$ is weakly first countable and
[hemicompact](../properties/hemicompact.md), then $X^*$ is weakly first
countable.

## Proof

If $X^*$ is weakly first countable, the
[weak base test at infinity](one-point-weak-base-test.md)
gives weak first countability of $X$ and increasing sets $E_n\subseteq X$
detecting compactness of closed sets. If $D$ has no accumulation point
in $X$, every subset of $D$ is closed. Each $D\cap E_n$ is therefore
compact and discrete, hence finite. Every singleton in $D$ is closed
and compact, so lies in some $E_n$. Thus $D$ is countable.

Conversely, for a hemicompact $X$ take successive finite unions of a
sequence of compact sets cofinal among compact subsets. These give the
required $E_n$, since a closed subset contained in a compact set is
compact. Apply the same test. $\blacksquare$
