---
name: The Pytkeev property in compactly generated spaces of countable tightness
kind: implication
hypotheses: [k2-space, countable-tightness, t1]
conclusion: pytkeev
status: lean
lean: TopologyByExample.PytkeevSpace.of_compactlyGenerated
---
## Statement

Every [compactly generated](../properties/k2-space.md)
[$T_1$](../properties/t1.md) space of
[countable tightness](../properties/countable-tightness.md) has the
[Pytkeev property](../properties/pytkeev.md).

## Proof

If $x\in\overline A\setminus A$, then $x$ lies outside the closure of
each singleton in $A$, since singletons are closed.
The [compact Hausdorff test argument](k2-closure-pytkeev-families.md)
therefore gives the required infinite subsets of $A$. $\blacksquare$
