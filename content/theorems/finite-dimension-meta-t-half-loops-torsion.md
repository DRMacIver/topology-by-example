---
name: 'Based loops and torsion in finite-dimensional meta-Lindelöf $T_{1/2}$ spaces'
kind: implication
hypotheses: [semilocally-simply-connected, locally-path-connected, t-half, meta-lindelof, finite-dimensional, aspherical]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.Escape.of_half
lean_proof: >-
  TopologyByExample.Escape.of_half h3
  (TopologyByExample.Escape.of_loops_at_centres h1)
---
## Statement

Suppose $X$ is [finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md),
[meta-Lindelöf](../properties/meta-lindelof.md),
[locally path connected](../properties/locally-path-connected.md) and
[semilocally simply connected](../properties/semilocally-simply-connected.md).
If $X$ is [$T_{1/2}$](../properties/t-half.md),
then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Each point [specialises to a closed point](t-half-closed-specialisations.md).
In finite dimension this gives [compact singleton closures](finite-dimensional-compact-point-closures.md).

Take a path connected open neighbourhood in which loops at the
centre contract in $X$. Conjugating by paths to the centre shows
that any two paths in the neighbourhood with common endpoints
are homotopic in $X$ relative to their endpoints.
The [criterion with countably compact point closures](finite-dimension-point-closures-path-torsion.md)
now applies. $\blacksquare$
