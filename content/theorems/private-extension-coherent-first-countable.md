---
name: Coherence of private extensions of first-countable well-filtered spaces
kind: transfer
operator: private-extension
clauses:
  - [~arg1.coherent, ~arg1.well-filtered, ~arg1.first-countable, result.coherent]
status: lean
lean: TopologyByExample.PrivateExtension.coherent_of_firstCountable
lean_proof: "fun _ _ _ ↦ TopologyByExample.PrivateExtension.coherent_of_firstCountable"
---
## Statement

Suppose $X$ is [first countable](../properties/first-countable.md),
[well-filtered](../properties/well-filtered.md) and
[coherent](../properties/coherent.md).
Then its [private extension](../operators/private-extension.md)
is coherent.

## Proof

The square $X^2$ is first countable and hence compactly generated.
Indeed, a convergent sequence together with its limit gives a compact
Hausdorff test for any failure of closedness, using the convergent
sequence space as domain.

For each closed $C\subseteq X$, the pairs with a common upper bound
in $C$ in the specialisation preorder form a closed subset of $X^2$ by
the [compact test argument](coherent-compactly-generated-square-sober.md).
That part of the argument uses only coherence, well-filteredness and
compact generation of the square. The
[ultrafilter criterion](coherent-directed-ultrafilter-limits.md)
now shows that any two limits of an ultrafilter have a common upper
bound that is also a limit. This
[passes to the private extension](private-extension-directed-limits.md),
where the same criterion gives coherence. $\blacksquare$
