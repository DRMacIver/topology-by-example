---
name: The finite support extension of an uncountable discrete space is not weakly Lindelöf
kind: transfer
operator: finite-support-extension
clauses:
  - [arg1.countable, ~arg1.discrete, ~result.weakly-lindelof]
status: lean
lean: TopologyByExample.FiniteSupportExtension.not_weaklyLindelof
lean_proof: "fun hd hw ↦ by let := hd; by_contra hc; exact TopologyByExample.FiniteSupportExtension.not_weaklyLindelof hc hw"
---
## Statement

If $X$ is uncountable and [discrete](../properties/discrete.md), its
[finite support extension](../operators/finite-support-extension.md)
is not [weakly Lindelöf](../properties/weakly-lindelof.md).

## Proof

For each finite $A\subseteq X$ take the set of all points with support
contained in $A$. Its trace on $X$ is $A$, open by discreteness, and
the condition on vertices holds by construction. These sets form an
open cover. Any countable subfamily misses some original point, which
is [isolated in the extension](finite-support-extension-open-embedding.md).
Thus the union of the subfamily is not dense. $\blacksquare$
