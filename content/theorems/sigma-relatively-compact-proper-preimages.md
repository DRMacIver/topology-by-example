---
name: Proper preimages of σ-relatively compact spaces
kind: general
concerns: {properties: [sigma-relatively-compact]}
status: lean
lean: TopologyByExample.CoverGames.SigmaRelative.preimage
---
## Statement

Let $f:X\to Y$ be continuous and closed with compact fibres.
If $Y$ is [σ-relatively compact](../properties/sigma-relatively-compact.md), then $X$ is σ-relatively compact.

## Proof

For a relatively compact set $A$ in $Y$, take any ultrafilter
containing $f^{-1}[A]$. Its image contains $A$, so has a limit $y$ by
the [ultrafilter criterion](relative-compactness-ultrafilters.md).
The original ultrafilter has a limit in $f^{-1}[\{y\}]$. Indeed,
otherwise each point of this compact fibre has a neighbourhood
outside the ultrafilter. Finitely many cover the fibre, and their
union contains the preimage of a neighbourhood of $y$ by closedness
of $f$. This contradicts convergence of the image ultrafilter.
Thus $f^{-1}[A]$ is relatively compact. Take the preimages of the
members of a countable cover by such sets. $\blacksquare$
