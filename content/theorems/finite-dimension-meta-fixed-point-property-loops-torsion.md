---
name: 'Based loops and torsion in finite-dimensional meta-Lindelöf spaces with the fixed-point property'
kind: implication
hypotheses: [semilocally-simply-connected, locally-path-connected, fixed-point-property, meta-lindelof, finite-dimensional, aspherical]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.Escape.of_fixed
lean_proof: >-
  TopologyByExample.Escape.of_fixed
  (TopologyByExample.Escape.of_loops_at_centres h1)
---
## Statement

Suppose $X$ is [finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md),
[meta-Lindelöf](../properties/meta-lindelof.md),
[locally path connected](../properties/locally-path-connected.md) and
[semilocally simply connected](../properties/semilocally-simply-connected.md).
If $X$ has the [fixed-point property](../properties/fixed-point-property.md),
then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

The fixed-point property supplies [closed specialisations](fixed-point-property-closed-specialization.md).
Each singleton closure is therefore [compact](finite-dimensional-compact-point-closures.md)
by finite dimension.

Take a path connected open neighbourhood in which loops at the
centre contract in $X$. Conjugating by paths to the centre shows
that any two paths in the neighbourhood with common endpoints
are homotopic in $X$ relative to their endpoints.
The [criterion with countably compact point closures](finite-dimension-point-closures-path-torsion.md)
now applies. $\blacksquare$
