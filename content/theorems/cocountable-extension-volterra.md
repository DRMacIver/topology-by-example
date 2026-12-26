---
name: 'The Volterra property in the co-countable extension'
kind: transfer
operator: cocountable-extension
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~result.volterra, arg2.volterra]
  - [~arg2.volterra, result.volterra]
status: lean
lean: TopologyByExample.CocountableExtension.volterra_iff
lean_proof: >-
  ⟨TopologyByExample.CocountableExtension.volterra_iff.mp,
  TopologyByExample.CocountableExtension.volterra_iff.mpr⟩
---
## Statement

Let $X,N$ be nonempty. The [co-countable extension](../operators/cocountable-extension.md)
$C(X,N)$ is [Volterra](../properties/volterra.md) if and only if $N$ is.

## Proof

Each copy of $N$ is [open](open-subspace-volterra.md), so inherits
the Volterra property. Conversely, two dense $G_\delta$ sets in the
extension have dense $G_\delta$ traces on every open copy. If $N$
is Volterra the intersection of the two sets is therefore dense
in each copy. These copies have dense union, so the intersection
is dense in the extension. $\blacksquare$
