---
name: Compact subspaces are scattered
status: lean
lean: TopologyByExample.HewittCondensedCorkscrew.scatteredSpace_of_isCompact
order: 60
---
## Statement

Every compact subspace of $X$ is scattered.

## Proof

A set meeting the ordinary part of each copy in at most one point is
closed. Its preimage in a copy has at most one ordinary point and two
ideal points. Every subset has the same property, so such a set is
also discrete. For a compact $K$, choose one point of $K$ from each
ordinary part that it meets. This closed discrete subset of $K$ must
be finite. Thus $K$ is contained in the union of finitely many images
$q_i(T_i)$.

Each image is closed, by [closedness of $q_i$](closed-plank.md), and
scattered. To see the latter, take a nonempty subset $D$ of the image.
If $D$ lies in the two attached points, it is finite and discrete.
Otherwise remove those two points from $D$, leaving $D'$. Its preimage
has an isolated point $t$ since $T_i$ is
[scattered](../../tychonoff-corkscrew/scattered.md). Take an open
neighbourhood $W$ of $t$ isolating it in this preimage. The point
$q_i(t)$ has singleton fibre in $T_i$ because $D'$ omits the attached
points. The complement in $X$ of $q_i(T_i\setminus W)$ is therefore
an open neighbourhood of $q_i(t)$ meeting $D'$ only there. Removing
the two attached points from the neighbourhood isolates $q_i(t)$ in $D$.

A finite union of closed scattered subspaces is scattered. For a
nonempty subset contained in the first piece, use scatteredness there.
Otherwise its part outside the first piece is relatively open and has
an isolated point by induction. Scatteredness passes to $K$. $\blacksquare$
