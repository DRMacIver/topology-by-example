---
name: 'Compactness tests in a private star'
kind: transfer
operator: private-star
conditions: [arg1.nonempty]
clauses:
  - [~arg1.countably-compact, result.countably-compact]
  - [~result.feebly-compact, arg1.countably-compact]
  - [~arg1.sequentially-compact, result.sequentially-compact]
  - [~result.sequentially-pseudocompact, arg1.sequentially-compact]
  - [~arg1.totally-countably-compact, result.totally-countably-compact]
  - [~result.weakly-compact-bounded, arg1.totally-countably-compact]
  - [~arg1.omega-bounded, result.compact-bounded]
  - [~result.compact-bounded, ~arg1.kc-space, arg1.omega-bounded]
status: lean
lean: TopologyByExample.PrivateStar.markedCompactness
---
## Statement

For nonempty $X$ write $Y$ for the [private star](../operators/private-star.md) of $X$.

* Countable, sequential and total countable compactness each pass from $X$ to $Y$.
* [Feeble compactness](../properties/feebly-compact.md) of $Y$ implies
  [countable compactness](../properties/countably-compact.md) of $X$.
* [Sequential pseudocompactness](../properties/sequentially-pseudocompact.md)
  of $Y$ implies [sequential compactness](../properties/sequentially-compact.md)
  of $X$.
* [Weak compact-boundedness](../properties/weakly-compact-bounded.md) of $Y$
  implies [total countable compactness](../properties/totally-countably-compact.md)
  of $X$.
* [ω-boundedness](../properties/omega-bounded.md) of $X$ implies
  [compact-boundedness](../properties/compact-bounded.md) of $Y$.
  The converse holds if $X$ is [KC](../properties/kc-space.md).

## Proof

Use the [isolated mark criterion](isolated-marks-and-compactness.md)
with the inclusion of the original space.
Each leaf belongs to every neighbourhood of its owner. The root
is the only possible exception.

Use the leaves $x_0$ as marks. Deleting the least open
neighbourhood of the root leaves a closed subspace consisting of
the original copy and the marks. The projection to $X$ is continuous
there, since it is continuous on the whole open private extension. $\blacksquare$
