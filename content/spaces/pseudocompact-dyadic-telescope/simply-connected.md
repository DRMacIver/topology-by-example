---
value: true
status: lean
lean: TopologyByExample.PseudoTelescope.simplyConnected
---
## Proof

Give the same set the finer topology obtained by dropping the
countability condition in the [definition](index.md), and call this
space $X'$. Fix $T$ and send $D$ to $o$. This retraction $X'\to T$
is a homotopy equivalence, since the identity until time one followed
by the retraction at time one gives a deformation retraction.
Continuity at time one follows because every neighbourhood of $o$
contains $D$. Thus $X'$ is [simply connected](../dyadic-telescope/simply-connected.md).

Every continuous map $f:S\to X$ from a separable space remains
continuous into $X'$. Indeed, a countable dense subset of $S$ meets
each nonempty inverse image of an isolated point in $D$. Thus
$f(S)\cap D$ is countable. Adjoining $D\setminus f(S)$ to an open
set of $X'$ gives an open set of $X$ with the same inverse image.

The continuous identity $X'\to X$ gives path connectedness.
Every loop in $X$ lifts to $X'$ by separability of the interval.
Its contraction there remains continuous in $X$. $\blacksquare$
