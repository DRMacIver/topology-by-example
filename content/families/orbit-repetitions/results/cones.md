---
name: 'The cone as a factor'
status: lean
lean: TopologyByExample.OrbitRepetition.cone
order: 20
---
## Statement

For infinite $J$ the cone $F_J$ is compact Hausdorff and contractible.
It is neither locally connected nor homogeneous. It has finitely many
homeomorphism orbits, all $F_\sigma$, and one of them is meagre.

## Proof

*Topology of the cone.* The cone is a subspace of a Hausdorff product
and the continuous image of the compact space $\{0,1\}^J\times[0,1]$.
Multiplying all coordinates by $s$ as $s$ decreases from one to zero
contracts it to the apex. The same operation contracts each open
sublevel of positive height. Thus these sublevels are connected.

*The apex.* By the [connected open set criterion](apex.md), no point
of positive height has a connected open neighbourhood inside the
complement of the apex. The intersection of all nonempty connected
open sets consists of the apex alone, since the open sublevels
exclude each other point in turn. Hence every homeomorphism fixes the apex,
and the cone has more than one orbit. The apex is closed and is
not isolated since the cone is connected and has more than one point.
Its orbit is therefore nowhere dense.

*All orbits.* Flipping any collection of bits acts continuously on
the cone by replacing the corresponding weighted coordinates $v_j$
by $t-v_j$. These involutions are transitive on each level. For
$d>0$ the map $(t,tb)\mapsto(t^d,t^db)$ is a homeomorphism with
inverse given by exponent $1/d$. Continuity at height zero follows
because every weighted coordinate is bounded by the height.
All intermediate heights can therefore be reached from height $1/2$.
Consequently there are at most three orbits. Each is the preimage
under the height map of a set that either lies in $\{0,1\}$ or
contains $(0,1)$. In either case the set of heights is closed or
open in the metric interval, hence $F_\sigma$. $\blacksquare$
