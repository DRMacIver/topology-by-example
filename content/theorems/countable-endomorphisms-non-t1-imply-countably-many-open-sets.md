---
name: Non-T₁ spaces with countably many continuous self-maps have countably many open sets
kind: implication
hypotheses: [countable-endomorphisms, ~t1]
conclusion: countably-many-open-sets
status: lean
lean: TopologyByExample.countablyManyOpenSets_of_countableEndomorphisms
---
## Statement

A space with [countably many continuous self-maps](../properties/countable-endomorphisms.md)
that fails [T₁](../properties/t1.md) has
[countably many open sets](../properties/countably-many-open-sets.md).

## Proof

Choose distinct points $a,b$ with $a\in\overline{\{b\}}$. Every open
neighbourhood of $a$ contains $b$. For an open set $U$, define
$f_U(x)=b$ on $U$ and $f_U(x)=a$ elsewhere. The preimage of an open
set is either empty, $U$, or the whole space, so $f_U$ is continuous.
Recovering $U$ as $f_U^{-1}(\{b\})$ gives an injection of the topology
into the set of continuous self-maps. $\blacksquare$
