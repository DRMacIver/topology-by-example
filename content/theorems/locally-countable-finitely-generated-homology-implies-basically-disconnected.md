---
name: Locally countable spaces with finitely generated homology are basically disconnected
kind: implication
hypotheses: [locally-countable, finitely-generated-homology]
conclusion: basically-disconnected
status: lean
lean: TopologyByExample.DegreeZeroHomology.basicallyDisconnected_of_fg
---
## Statement

Every [locally countable](../properties/locally-countable.md) space with
[finitely generated total homology](../properties/finitely-generated-homology.md)
is [basically disconnected](../properties/basically-disconnected.md).

## Proof

Finite generation of $H_0(X;\mathbb Z)$ forces every continuous
real-valued function $f$ to have
[finite image](degree-zero-locally-countable-real-images.md).
Its cozero set is the inverse image of the finite set $f(X)\setminus\{0\}$,
so it is closed as well as open. Its closure is itself. $\blacksquare$
