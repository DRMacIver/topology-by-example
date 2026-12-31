---
name: 'Countably pracompact spaces with Fréchet–Urysohn one-point compactification are compact under $R_1$ or unique sequential limits'
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.frechet-urysohn, ~arg1.r1, ~arg1.countably-pracompact, arg1.compact]
  - [~result.frechet-urysohn, ~result.unique-sequential-limits, ~arg1.countably-pracompact, arg1.compact]
status: lean
lean: TopologyByExample.Alpha.compact_of_onePoint_pracompact
lean_proof: >-
  ⟨fun f r ↦ @TopologyByExample.Alpha.compact_of_onePoint_pracompact X t f (.inl r),
  fun f u ↦ @TopologyByExample.Alpha.compact_of_onePoint_pracompact X t f (.inr u)⟩
---
## Statement

Suppose $X$ is [countably pracompact](../properties/countably-pracompact.md)
and the [one-point compactification](../operators/one-point-compactification.md)
$X^*$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md).
If $X$ is [$R_1$](../properties/r1.md) or $X^*$ has
[unique sequential limits](../properties/unique-sequential-limits.md),
then $X$ is [compact](../properties/compact.md).

## Proof

Take a dense set $D$ witnessing countable pracompactness. If $X$ were
noncompact, $X$ and hence $D$ would be dense in $X^*$. Choose a sequence
from $D$ tending to $\infty$. It has a cluster point in $X$. Since
$X$ inherits the Fréchet–Urysohn property, it is sequential and
therefore [pseudoradial](sequential-implies-pseudoradial.md).
The sequence has a [convergent subsequence](pseudoradial-cluster-subsequence.md)
in $X$.

This contradicts uniqueness of sequential limits if $X^*$ has that
property. In the $R_1$ case, the range of the subsequence together
with its ordinary limit is compact. By the $R_1$ property, every point of its closure in $X$
is indistinguishable from one of its points, so this closure is compact.
The complement of the closure in $X^*$ is a neighbourhood of $\infty$ missing the
subsequence, again a contradiction. $\blacksquare$
