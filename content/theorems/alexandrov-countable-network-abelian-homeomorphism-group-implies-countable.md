---
name: Countable networks in Alexandrov spaces with abelian homeomorphism groups
kind: implication
hypotheses: [alexandrov, countable-network, abelian-homeomorphism-group]
conclusion: countable
status: lean
lean: TopologyByExample.NetworkMultiplicity.alexandrov_countable_abelian
---
## Statement

An [Alexandrov space](../properties/alexandrov.md) with a
[countable network](../properties/countable-network.md) and an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
is [countable](../properties/countable.md).

## Proof

Three distinct topologically indistinguishable points $x,y,z$ would give
two homeomorphisms $(x\,y)$ and $(y\,z)$ that do not commute, since
swapping indistinguishable points preserves every open set. Each class
therefore has at most two points. Apply the
[network bound](alexandrov-network-countable-classes.md) with
$\kappa = \aleph_0$. $\blacksquare$
