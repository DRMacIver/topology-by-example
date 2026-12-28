---
name: Countable π-character reflected by the Katětov extension
kind: transfer
operator: katetov-extension
clauses:
  - [~result.countable-pi-character, arg1.countable-pi-character]
status: lean
lean: TopologyByExample.KatetovExtension.reflect_piCharacter
lean_proof: fun h ↦ @TopologyByExample.KatetovExtension.reflect_piCharacter _ _ h
---
## Statement

If the [Katětov extension](../operators/katetov-extension.md) of $X$
has [countable π-character](../properties/countable-pi-character.md),
then so does $X$.

## Proof

At $x\in X$, keep the members of a countable local π-base that
are contained in $X$. Every open neighbourhood of $x$ in $X$ is
[open in the extension](katetov-extension-embedding.md), so contains
a member of the retained family. $\blacksquare$
