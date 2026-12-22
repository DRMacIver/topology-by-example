---
name: Countable networks in Alexandrov spaces with torsion homeomorphism groups
kind: implication
hypotheses: [alexandrov, countable-network, torsion-homeomorphism-group]
conclusion: countable
status: lean
lean: TopologyByExample.NetworkMultiplicity.alexandrov_countable_torsion
---
## Statement

An [Alexandrov space](../properties/alexandrov.md) with a
[countable network](../properties/countable-network.md) and a
[torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
is [countable](../properties/countable.md).

## Proof

An infinite class of topologically indistinguishable points would contain
distinct points $x_n$ indexed by $n \in \mathbb Z$. Shifting $x_n$ to
$x_{n+1}$ and fixing all other points preserves every open set, giving
a homeomorphism of infinite order. Thus every class is finite. Apply the
[network bound](alexandrov-network-countable-classes.md) with
$\kappa = \aleph_0$. $\blacksquare$
