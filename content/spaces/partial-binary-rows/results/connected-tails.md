---
name: Connected tails
status: lean
lean: TopologyByExample.SeparableLevels.tail_preconnected
---
## Statement

For each level $\ell$, the set of all points at levels greater than or
equal to $\ell$ is connected.

## Proof

Suppose this tail splits into two disjoint nonempty relatively open
sets. Choose two finite prescriptions whose basic open sets meet the
tail and lie there on opposite sides. The prescriptions conflict on some
coordinate. Otherwise the ordinary points at $\ell$ would realise the
joint prescription, since all prescribed bits below $\ell$ must be zero.

Choose the pair of prescriptions so that the highest level $m$ of a
conflict is as low as possible. Necessarily $m\ge\ell$. At $m$ choose
a boundary point realising both prescriptions strictly above $m$.
Such a point exists by independence at the first level of a block and
by allowing finite changes at every other level.

Take a basic neighbourhood of this point lying in the tail on its own
side of the separation. Its prescription mentions no coordinate at $m$,
and it agrees with the opposite prescription wherever both prescribe a
bit above $m$. Thus the new pair has all its conflicts below $m$, a
contradiction. $\blacksquare$
