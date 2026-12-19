---
name: The Reznichenko property implies countable tightness
kind: implication
hypotheses: [reznichenko]
conclusion: countable-tightness
status: lean
lean: TopologyByExample.ReznichenkoSpace.countablyTight
---
## Statement

Any space with the [Reznichenko property](../properties/reznichenko.md)
has [countable tightness](../properties/countable-tightness.md).

## Proof

Suppose $x\in\overline A$. If $x\in A$, take $\{x\}$. Otherwise the
union of the finite sets supplied by the Reznichenko property is
a countable subset of $A$ meeting every neighbourhood of $x$. $\blacksquare$
