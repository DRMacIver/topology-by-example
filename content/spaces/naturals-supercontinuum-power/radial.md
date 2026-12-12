---
value: false
status: lean
lean: TopologyByExample.NaturalsSupercontinuumPower.not_radial
---
Choose $\omega_1$ distinct coordinates. By using the values $0$ and $1$
there and copying a fixed chosen coordinate elsewhere we embed the
[Cantor cube of weight $\aleph_1$](../cantor-cube-omega-one/index.md).
Restriction to the chosen coordinates followed by replacing every nonzero
entry by $1$ is a continuous left inverse.

Let $A$ be the set of points of this cube with finite support. Every
basic neighbourhood of the constant $1$ meets $A$, since it constrains
only finitely many coordinates. No countable subset of $A$ has this
property, as its supports together miss some coordinate. Thus a well-ordered
sequence in $A$ converging to the constant $1$ could have no countable
cofinal subset. For each of countably many distinct coordinates choose
a stage beyond which the coordinate is $1$. All these stages have a
common upper bound, forcing a term of infinite support. A convergent
sequence of the required kind in the embedded copy would project back
to one in the cube. $\blacksquare$
