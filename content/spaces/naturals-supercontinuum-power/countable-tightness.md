---
value: false
status: lean
lean: TopologyByExample.NaturalsSupercontinuumPower.not_tight
---
Choose $\omega_1$ distinct coordinates. By using the values $0$ and $1$
there and copying a fixed chosen coordinate elsewhere we embed the
[Cantor cube of weight $\aleph_1$](../cantor-cube-omega-one/index.md).
Restriction to the chosen coordinates followed by replacing every nonzero
entry by $1$ is a continuous left inverse.

Let $A$ be the set of points of this cube with finite support. Every
basic neighbourhood of the constant $1$ meets $A$, since it constrains
only finitely many coordinates. No countable subset of $A$ has this
property, as its supports together miss some coordinate. Applying the continuous left
inverse to a putative countable witness in the embedded copy would
give such a witness in the cube. $\blacksquare$
