---
name: Ultrafilters and compactness relative to a space
kind: general
concerns: {properties: [sigma-relatively-compact]}
status: lean
lean: TopologyByExample.CoverGames.RelativePiece.iff_ultrafilter
---
## Statement

Let $A\subseteq X$. Every open cover of $X$ has a finite subfamily
covering $A$ if and only if every ultrafilter on $X$ containing $A$
converges to some point of $X$.

## Proof

An ultrafilter without a limit misses some open neighbourhood
of each point. All the open sets outside the ultrafilter therefore
cover $X$, but no finite union of them belongs to the ultrafilter.
A set in the ultrafilter cannot be covered by such a union.

Conversely, if no finite part of an open cover covers $A$, the
complements of the cover members together with $A$ have the finite
intersection property. Extend this family to an ultrafilter. Every
point lies in some cover member, so it cannot be a limit. $\blacksquare$
