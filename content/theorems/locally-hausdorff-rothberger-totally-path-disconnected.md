---
name: Paths in locally Hausdorff Rothberger spaces
kind: implication
hypotheses: [locally-hausdorff, rothberger]
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.CoverGames.no_paths_locallyHausdorff
---
## Statement

Every [locally Hausdorff](../properties/locally-hausdorff.md)
[Rothberger](../properties/rothberger.md) space is
[totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

Suppose $p:[0,1]\to X$ is a nonconstant path. Cover $X$ by open
Hausdorff subspaces. The path components of their inverse images are
open in the interval, so $p$ must be nonconstant on one of these
components. Otherwise it would be locally constant and hence constant.

Joining two points of that component with distinct images gives a path
between distinct points in a Hausdorff subspace of $X$. It
[contains an arc](hausdorff-path-contains-arc.md), giving a continuous
injection $f:[0,1]\to X$. Each fibre has Lebesgue measure zero, contrary
to the [measure obstruction](locally-hausdorff-rothberger-null-fibres.md).
$\blacksquare$

More strongly, these spaces are [punctiform](locally-hausdorff-rothberger-punctiform.md), and
[punctiform spaces are totally path disconnected](punctiform-implies-totally-path-disconnected.md).
