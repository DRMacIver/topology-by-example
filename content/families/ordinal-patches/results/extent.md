---
name: 'Countable extent and ladders'
order: 7
status: lean
lean: TopologyByExample.OrdinalPatches.System.extent_test
---
## Statement

The following conditions are equivalent.

1. $X(K)$ has [countable extent](../../../properties/countable-extent.md).
2. Every uncountable $E\subseteq\Omega$ meets some $K_\alpha$ infinitely often.
3. Every such $E$ contains a *ladder* in a patch, a strictly increasing
   sequence in $E\cap K_\alpha$ tending to $\alpha$ from below in
   the ordinary ordinal topology.

## Proof

*From ladders to countable extent.* A ladder gives an infinite
intersection, and [infinite intersections](accumulation.md) give
accumulation points. The same criterion gives the converse
from countable extent to infinite intersections.

*From an infinite intersection to a ladder.* Take an
[accumulation point](accumulation.md) $\alpha$ of $E$. The
[base of cuts](base.md) gives points of $E\cap K_\alpha$
strictly below $\alpha$ and strictly above any prescribed
$\beta<\alpha$. Also $\alpha>0$ since $0$ is isolated.
List the predecessors of $\alpha$ using
[countability](../../../spaces/omega-one/results/initial-segments-countable.md),
with repetitions allowed. At each step choose such a point
above the next predecessor and above every point already chosen.
The resulting sequence is a ladder. $\blacksquare$
