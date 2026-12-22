---
name: A weight bound for Alexandrov spaces with torsion homeomorphism groups
kind: implication
hypotheses: [alexandrov, weight-at-most-c, torsion-homeomorphism-group]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.NetworkMultiplicity.alexandrov_weight_torsion
---
## Statement

An [Alexandrov space](../properties/alexandrov.md) of
[weight at most $\mathfrak c$](../properties/weight-at-most-c.md) with a
[torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

If an indistinguishability class were infinite, we could shift a sequence
of distinct points indexed by $\mathbb Z$ in that class by one place,
fixing all remaining points. This permutation preserves every open set,
contradicting the assumption that all homeomorphisms have finite order.
Thus each class is finite. A basis is a network, so the
[network bound](alexandrov-network-countable-classes.md) applies with
$\kappa = \mathfrak c$. $\blacksquare$
