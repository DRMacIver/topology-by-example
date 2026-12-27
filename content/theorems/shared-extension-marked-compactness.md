---
name: 'Compactness tests in a shared extension'
kind: transfer
operator: shared-extension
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
lean: TopologyByExample.SharedExtension.markedCompactness
---
## Statement

For nonempty $X$ write $Y$ for the [shared extension](../operators/shared-extension.md) of $X$.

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
Each private leaf belongs to every neighbourhood of its owner,
and each hub belongs to every neighbourhood of every original point.

Use the private leaves as marks. Deleting the open set of hubs
leaves a closed subspace consisting of the original copy and the marks.
On this subspace the projection to $X$ is continuous, since the inverse
image of an open set is the trace of its open expansion. $\blacksquare$
