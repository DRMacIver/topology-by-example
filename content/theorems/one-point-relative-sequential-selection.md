---
name: 'Compactness, Fréchet selection and fan tightness for locally relatively compact spaces with sequential one-point compactification'
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.sequential, ~arg1.locally-relatively-compact, ~arg1.countably-compact, arg1.compact]
  - [~result.sequential, ~arg1.locally-relatively-compact, ~arg1.countably-paracompact, ~arg1.frechet-urysohn, result.frechet-urysohn]
  - [~result.sequential, ~arg1.locally-relatively-compact, ~arg1.countably-paracompact, ~result.alpha-4, ~arg1.countable-fan-tightness, result.countable-fan-tightness]
status: lean
lean: TopologyByExample.OnePointTests.relative_closed
lean_proof: >-
  ⟨fun s r c ↦ @TopologyByExample.OnePointTests.relative_compact X t s r c,
  fun s r c f ↦ @TopologyByExample.OnePointTests.relative_frechet X t s r c f,
  fun s r c a ↦ @TopologyByExample.OnePointTests.relative_fan X t s r c a⟩
---
## Statement

Suppose $X$ is [locally relatively compact](../properties/locally-relatively-compact.md)
and its [one-point compactification](../operators/one-point-compactification.md)
$X^*$ is [sequential](../properties/sequential.md). If $X$ is
[countably compact](../properties/countably-compact.md), then $X$
is [compact](../properties/compact.md).

If $X$ is [countably paracompact](../properties/countably-paracompact.md),
then the [Fréchet–Urysohn property](../properties/frechet-urysohn.md)
passes from $X$ to $X^*$. If additionally $X^*$ has
[$\alpha_4$](../properties/alpha-4.md), then
[countable fan tightness](../properties/countable-fan-tightness.md)
passes from $X$ to $X^*$ as well.

## Proof

Every closed countably compact subset $F$ of $X$ is compact.
Indeed, $X$ is [sequential](one-point-compactification-sequential-reflection.md),
so its closed subspace $F$ is sequential and hence
[sequentially compact](sequential-countably-compact-implies-sequentially-compact.md).
If $F$ were noncompact it would fail to be closed in $X^*$, giving
a sequence in $F$ tending to $\infty$. A subsequence converges also
to an ordinary point of $F$. This point has a neighbourhood with
compact closure, so the subsequence eventually lies in a closed
compact subset of $X$, contradicting convergence to $\infty$.

Taking $F=X$ gives the first claim. The
[Fréchet selection test](one-point-countably-compact-cover-test.md)
and the [fan tightness test](one-point-countably-compact-countable-properties.md)
give the other two. $\blacksquare$
