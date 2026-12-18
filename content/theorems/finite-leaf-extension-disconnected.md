---
name: Private sequences obstruct local connectedness
kind: transfer
operator: finite-leaf-extension
conditions: [arg1.nonempty]
clauses:
  - [result.has-isolated-point]
  - [result.has-nontrivial-convergent-sequence]
  - [~result.connected]
  - [~result.locally-connected]
status: lean
lean: TopologyByExample.FiniteLeafExtension.not_locallyConnected
lean_proof: >-
  ⟨inferInstance, inferInstance, TopologyByExample.FiniteLeafExtension.not_connected,
  TopologyByExample.FiniteLeafExtension.not_locallyConnected⟩
---
## Statement

For nonempty $X$, the [private sequence extension](../operators/finite-leaf-extension.md)
has isolated points and a nontrivial convergent sequence. It is
neither connected nor locally connected.

## Proof

Fix $x\in X$. The distinct isolated points $d(x,n)$ converge to $x$.
Each forms a proper clopen singleton, so the extension is disconnected.
Every neighbourhood of $x$ contains such a singleton and $x$ itself.
Thus $x$ has no connected neighbourhood. $\blacksquare$
