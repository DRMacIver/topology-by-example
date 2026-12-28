---
name: 'Countable compactness for a prescribed initial chain'
order: 14
when: [realisable]
status: lean
lean: TopologyByExample.GammaTowers.Chain.compact_iff_least
---
## Statement

For a realisable chain, $X(C)$ is countably compact if and only if
[$\mathfrak t=\aleph_1$](../../../axioms/tower-number-aleph-one.md).

## Proof

*From the tower number.* The [realisation test](realisable.md)
forces the chain to be hitting. Apply the
[countable compactness criterion](countably-compact.md).

*To the tower number.* Countable compactness makes the chain
hitting. Such a chain [gives a tower of length $\omega_1$](least.md). $\blacksquare$
