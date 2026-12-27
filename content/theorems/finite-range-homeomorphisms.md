---
name: Comparing homeomorphisms on the principal evaluations
kind: general
concerns:
  properties: [connected, contractible]
  spaces: [finite-range-evaluations]
status: lean
lean: TopologyByExample.BingFunctions.homeomorph_homotopic_iff
---
## Statement

For infinite $A,B$, homeomorphisms $h,k:X_A\to X_B$ of
[finite-range function spaces](../spaces/finite-range-evaluations/index.md)
are homotopic if and only if they disagree on at most countably
many principal evaluations.

## Proof

Both maps send $D_A$ bijectively onto $D_B$, since these are the
points without [singleton $G_\delta$ sets](finite-range-intrinsic.md).
The two exceptional sets of the
[homotopy criterion](finite-range-homotopy.md) are therefore in
bijection with the set of principal inputs on which the maps
differ. $\blacksquare$
