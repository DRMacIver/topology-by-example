---
name: Countable homogeneous subspaces of upper labellings
status: lean
lean: TopologyByExample.SmallInduced.existence
order: 1
---
## Statement

For the induced group $W$ there exists a subspace with all the
properties in the [definition](../index.md).

## Proof

We give the construction for any countable nontrivial group $G$.
For orbits in $Q$ write $p\le q$ if some representative of $q$
extends one of $p$. The least neighbourhood of $p$ consists of the
orbits above it, since its preimage is a union of principal upward
sets. Mutual extension implies equality of orbits.

Start with one orbit and repeat the following additions countably
many times. Make the choices for each finite input once and for all.

* For each pair of current orbits choose a homeomorphism of $Q$ sending
  the first to the second. Permute positions to match the two domains
  and their complements, then translate on the right at each occupied
  position to match the labels. These operations preserve extension
  in both directions and commute with left translation. Add the
  image and inverse image of every current point under this map.
* For each current orbit split the blanks of a representative into two infinite
  sets. For each part add the orbits of two extensions, filling that
  part with either of two distinct constant labels.
* For every nonempty finite set $T$ of current orbits, choose disjoint
  infinite sets $A,B,D$ of positions so that $A$ meets the domain of
  every member of $T$ infinitely often. Repeatedly take fresh positions
  from each domain for $A$ and reserve two further fresh positions for
  $B,D$. For each representative $x$ of any current orbit lying above
  some member of $T$, restrict $x$ to $A$, then adjoin the label $1$
  throughout $B$, then restrict to $B$. Add the orbits of all three
  results. Each domain stays infinite and $D$ stays blank.

There are countably many finite inputs at each step and countably
many lifts of each orbit. The resulting union is countable. Each
finite input occurs at some step so all its outputs lie in the union.
The chosen motions restrict to homeomorphisms, giving homogeneity.

For a point $p$ and its four extensions $q$, impose $h(p)\ge p$
and $h(q)\ge q$ on a homeomorphism of the union. These are open
conditions in the compact-open topology. Orient all representatives
over a fixed labelling of $p$, uniquely determined by a single
occupied position. Each image $h(q)$ must extend both $q$ and
$h(p)$ in this orientation. A new entry of $h(p)$ would have
to equal two distinct labels. Thus $h(p)=p$. As in the
[case of two signs](../../upper-signs/compact-open-homeo-group.md),
this gives continuous inversion. Composition is continuous since
the least neighbourhoods are compact.

The projection from $E$ is a covering. Each principal open set
is disjoint from all its nonidentity translates and the projection
is open. Restrict this covering to the union just constructed.
Cover any nonempty compact set upstairs by finitely many principal
opens of its points, and take $T$ to be the orbits of those points.
The three operations for $T$ contract its inclusion. They preserve
extension and so are continuous for the upward topologies. Successive
maps starting with the inclusion are pointwise comparable in a
fixed direction. The smaller map at time zero and the larger one at
positive times give a homotopy. The last map is constant.

Apply this to pairs of points and images of spheres. The restricted
covering space is path connected and weakly contractible, since a
contraction of a sphere map extends it over a ball. Consequently the
quotient is path connected and aspherical, with fundamental group
$G$ by the [lifted endpoint argument](../../shift-labels/results/fundamental-group.md).
$\blacksquare$
