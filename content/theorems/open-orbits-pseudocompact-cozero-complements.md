---
name: Cozero complements from open orbits and pseudocompactness
kind: implication
hypotheses: [open-orbits, pseudocompact, lindelof, countable-chain-condition]
conclusion: cozero-complemented
status: lean
lean: TopologyByExample.CozeroOrbits.complemented
---
## Statement

Every [pseudocompact](../properties/pseudocompact.md)
[Lindelöf](../properties/lindelof.md) space with
[open orbits](../properties/open-orbits.md) that satisfies the
[countable chain condition](../properties/countable-chain-condition.md)
is [cozero complemented](../properties/cozero-complemented.md).

## Proof

Fix a cozero set $U$. Choose a maximal family of pairwise disjoint
nonempty cozero sets disjoint from $U$, using Zorn's lemma.
Indeed the union of any chain of such families again has these
properties. The family is countable by the countable chain condition.

Its union $V$ is cozero, as is $U\cup V$. To see this for any countable
union, take the continuous map whose coordinates are the defining
real functions and compose it with distance from zero in a compatible
metric on the countable product of real lines.

Every nonempty cozero set meets $U\cup V$, since otherwise it could
be added to the family. Thus $U\cup V$ is
[dense](open-orbits-cozero-density.md), and $V$ is a cozero
complement of $U$. $\blacksquare$
