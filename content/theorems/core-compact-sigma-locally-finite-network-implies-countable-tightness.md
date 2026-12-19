---
name: Core-compact spaces with a σ-locally finite network have countable tightness
kind: implication
hypotheses: [sigma-locally-finite-network, core-compact]
conclusion: countable-tightness
status: lean
lean: TopologyByExample.countablyTight_of_coreCompact_network
---
## Statement

Every [core-compact](../properties/core-compact.md) space with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
has [countable tightness](../properties/countable-tightness.md).

## Proof

Fix $x\in X$ and choose an open neighbourhood $V$ of $x$ way below $X$.
For each locally finite layer of the network, cover $X$ by open sets
each meeting only finitely many members of that layer. Finitely many
of these open sets cover $V$, so only finitely many members of the layer
meet $V$. The nonempty traces of the network members on $V$ therefore form
a countable network for $V$.

It follows that $V$ is
[hereditarily separable](countable-network-implies-hereditarily-separable.md)
and has [countable tightness](hereditarily-separable-implies-countable-tightness.md).
If $x\in\overline A$, then $x$ belongs to the closure of $A\cap V$ in $V$.
A countable subset of $A\cap V$ witnessing this also witnesses
$x\in\overline A$ in $X$. $\blacksquare$
