---
name: 'Based loops and torsion in finite-dimensional meta-Lindelöf $R_0$ spaces'
kind: implication
hypotheses: [semilocally-simply-connected, locally-path-connected, r0, meta-lindelof, finite-dimensional, aspherical]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.Escape.of_r0
lean_proof: >-
  TopologyByExample.Escape.of_r0
  (TopologyByExample.Escape.of_loops_at_centres h1)
---
## Statement

Suppose $X$ is [finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md),
[meta-Lindelöf](../properties/meta-lindelof.md),
[locally path connected](../properties/locally-path-connected.md) and
[semilocally simply connected](../properties/semilocally-simply-connected.md).
If $X$ is [$R_0$](../properties/r0.md),
then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

In an $R_0$ space a singleton closure consists of indistinguishable
points, so any open cover of it has a one-member subcover.

Take a path connected open neighbourhood in which loops at the
centre contract in $X$. Conjugating by paths to the centre shows
that any two paths in the neighbourhood with common endpoints
are homotopic in $X$ relative to their endpoints.
The [criterion with countably compact point closures](finite-dimension-point-closures-path-torsion.md)
now applies. $\blacksquare$
