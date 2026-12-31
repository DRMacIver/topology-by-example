---
name: 'Based loops and torsion in finite-dimensional meta-Lindelöf spaces with finite orbit height'
kind: implication
hypotheses: [semilocally-simply-connected, locally-path-connected, torsion-homeomorphism-group, finitely-many-orbits, meta-lindelof, finite-dimensional, aspherical]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.Escape.of_orbits
lean_proof: >-
  TopologyByExample.Escape.of_orbits
  (TopologyByExample.Escape.of_loops_at_centres h1)
---
## Statement

Suppose $X$ is [finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md),
[meta-Lindelöf](../properties/meta-lindelof.md),
[locally path connected](../properties/locally-path-connected.md) and
[semilocally simply connected](../properties/semilocally-simply-connected.md).
If $X$ has a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
with [finitely many orbits](../properties/finitely-many-orbits.md),
then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Each singleton closure contains a
[minimal closed class](torsion-finite-orbits-minimal-specialisation.md).
Thus the singleton closures are
[compact in finite dimension](finite-dimension-minimal-classes-compact-point-closures.md).

Take a path connected open neighbourhood in which loops at the
centre contract in $X$. Conjugating by paths to the centre shows
that any two paths in the neighbourhood with common endpoints
are homotopic in $X$ relative to their endpoints.
The [criterion with countably compact point closures](finite-dimension-point-closures-path-torsion.md)
now applies. $\blacksquare$
