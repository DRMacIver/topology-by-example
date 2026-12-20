---
value: false
status: lean
lean: TopologyByExample.Spaces.CountableMetricHedgehog.Square.orbits
---
Every homeomorphism fixes the square pointwise. To see this, first
observe that $X\setminus H$ supports no nonidentity homeomorphism.
A homeomorphism fixing $H$ pointwise preserves $K$ and its restriction to $K$
must be the identity by [rigidity](../rigid-square/rigid.md).

In contrast, any open set meeting $H$ contains a nonempty open interval
strictly inside a spine. There is a nonidentity homeomorphism supported
there. Indeed the [real line](../real-line/strongly-locally-homogeneous.md)
admits such motions on every open interval, and these restrict to the
spine and [extend](compact-open-homeo-group.md) by the identity.

Thus $X\setminus H$ is the largest open set supporting no nonidentity
homeomorphism. This property is preserved under homeomorphisms by
conjugation, so $X\setminus H$ is invariant. Its closure is the whole
square since the square is connected and nontrivial. Rigidity now fixes
every point of this infinite subspace. $\blacksquare$
