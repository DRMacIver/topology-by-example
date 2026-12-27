---
name: "The topology of a countable quasi-sober hereditarily connected space"
kind: implication
hypotheses: [countable, hereditarily-connected, quasi-sober]
conclusion: countably-many-open-sets
status: lean
lean: TopologyByExample.Cardinals.countablyManyOpenSets_of_quasiSober
---
## Statement

A [countable](../properties/countable.md),
[hereditarily connected](../properties/hereditarily-connected.md), [quasi-sober](../properties/quasi-sober.md) space
has [countably many open sets](../properties/countably-many-open-sets.md).

## Proof

Let $U$ be a proper open set. Any two open sets meeting its complement
are comparable by inclusion, so their intersection also meets the complement.
Thus the complement is an irreducible closed set. By quasi-sobriety it is
the closure of some point. This leaves at most countably many possibilities
for $U$, and adjoining the whole space preserves countability. $\blacksquare$
