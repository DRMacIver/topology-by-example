---
name: Two-pole extension
arity: 1
lean: TopologyByExample.TwoPoleExtension {arg1}
notation: 'S({arg1})'
phrase: the two-pole extension of {arg1}
---
## Definition

The **two-pole extension** $S(X)$ is obtained from $X$ by adjoining
two distinct new points $p$ and $q$, called poles. Keep every open
subset of $X$ and add $X\cup\{p\}$, $X\cup\{q\}$ and the whole space
as open sets. These sets form a topology, since the only open sets
meeting $\{p,q\}$ contain all of $X$.

Thus $S(X)$ is the union of two [open extensions](open-extension.md)
of $X$ with their copies of $X$ identified.

## Notes

Each pole has a smallest open neighbourhood, namely the copy of the
open extension containing it. These neighbourhoods contract to their
respective poles and meet in [a copy of $X$](../theorems/two-pole-extension-open-embedding.md).
This cover [shifts positive singular homology up one degree](../theorems/two-pole-extension-homology.md).
It also makes the extension [simply connected](../theorems/two-pole-extension-simply-connected.md)
whenever $X$ is nonempty and path connected.
