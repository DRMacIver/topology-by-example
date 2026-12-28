---
name: Countable tightness reflected by the Katětov extension
kind: transfer
operator: katetov-extension
clauses:
  - [~result.countable-tightness, arg1.countable-tightness]
status: lean
lean: TopologyByExample.KatetovExtension.reflect_countablyTight
lean_proof: fun h ↦ @TopologyByExample.KatetovExtension.reflect_countablyTight _ _ h
---
## Statement

If the [Katětov extension](../operators/katetov-extension.md) of $X$
has [countable tightness](../properties/countable-tightness.md),
then so does $X$.

## Proof

Given $x\in\overline A$ in $X$, take a countable subset of $A$
whose closure in the extension contains $x$. Its closure in the
[original subspace](katetov-extension-embedding.md) still contains
$x$. $\blacksquare$
