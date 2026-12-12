---
name: Nonempty compact ultraconnected spaces are contractible
kind: implication
hypotheses: [compact, ultraconnected]
conditions: [nonempty]
conclusion: contractible
status: lean
lean: TopologyByExample.SpecializationContractions.compact_ultraconnected_contractible
---
## Statement

Every nonempty [compact](../properties/compact.md)
[ultraconnected](../properties/ultraconnected.md) space is
[contractible](../properties/contractible.md).

## Proof

The nonempty closed sets have the finite intersection property by
ultraconnectedness. Compactness gives a point $p$ common to all of them.
The only open neighbourhood of $p$ is therefore $X$.

Define $H(t,x)=x$ for $0\leq t<1$ and $H(1,x)=p$. For a proper open set
$U$ the preimage is $[0,1)\times U$, which is open in $[0,1]\times X$.
Thus $H$ contracts $X$ to $p$. $\blacksquare$
