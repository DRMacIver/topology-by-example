---
name: Nontrivial connected components of second-countable countable dense homogeneous spaces
kind: general
concerns:
  properties: [second-countable, countable-dense-homogeneous, homogeneous, connected]
status: lean
lean: TopologyByExample.PolishSpaces.nontrivial_component_cdh
---
## Statement

In a [second-countable](../properties/second-countable.md)
[countable dense homogeneous](../properties/countable-dense-homogeneous.md)
space, every connected component containing at least two points is clopen,
[homogeneous](../properties/homogeneous.md) and countable dense homogeneous.

## Proof

Such a component lies in a single [orbit](cdh-orbit-decomposition.md) of the
homeomorphism group. The orbit is clopen, homogeneous and countable dense
homogeneous. Working inside this orbit, write $X$ for it and $C$ for the
component. The components of $X$ are also components of the original space
because $X$ is clopen.

By homogeneity all components of $X$ have at least two points. Take a
countable dense set and add, for every point in it, another point in the same
component. The resulting countable dense set meets no component exactly once,
so the same holds for every countable dense set. If $C$ had empty interior,
its complement would contain a countable dense subset of $X$, by second
countability. Adding just one point of $C$ gives a contradiction. Homogeneity
now makes every component open, since homeomorphisms permute the components.
The restriction of any homeomorphism taking one point of $C$ to another
is a homeomorphism of $C$, giving homogeneity of $C$.

All components are homeomorphic to $C$ and there are only countably many,
by second countability. Given two countable dense sets $A,B$ in $C$, repeat
each across all components using a chosen homeomorphism from $C$ to each
component. The two resulting countable dense sets in $X$ are matched by a
homeomorphism. Restricting it to one component and using the chosen
identifications on its domain and image gives a homeomorphism of $C$ taking
$A$ to $B$. $\blacksquare$
