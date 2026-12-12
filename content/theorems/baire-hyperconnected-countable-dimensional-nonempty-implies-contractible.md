---
name: Nonempty Baire hyperconnected countable-dimensional spaces are contractible
kind: implication
hypotheses: [baire, hyperconnected, countable-dimensional]
conditions: [nonempty]
conclusion: contractible
status: lean
lean: TopologyByExample.contractible_of_baire_preirreducible_countableDimensional
---
## Statement

Every nonempty [Baire](../properties/baire.md)
[hyperconnected](../properties/hyperconnected.md)
[countable-dimensional](../properties/countable-dimensional.md) space
is [contractible](../properties/contractible.md).

## Proof

Choose $p$ with [dense singleton](baire-hyperconnected-countable-dimensional-dense-singleton.md).
Set $H(0,x)=x$ and $H(t,x)=p$ for $0<t\le1$. Every nonempty open set
$U$ contains $p$, so its preimage is
$([0,1]\times U)\cup((0,1]\times X)$, which is open. Thus $H$ is a
contraction. $\blacksquare$
