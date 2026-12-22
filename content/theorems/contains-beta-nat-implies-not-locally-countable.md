---
name: Locally countable spaces omit $\beta\mathbb N$
kind: implication
hypotheses: [contains-beta-nat]
conclusion: ~locally-countable
status: lean
lean: TopologyByExample.ContainsBetaNat.not_locallyCountable
---
## Statement

A space [containing a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md) is not [locally countable](../properties/locally-countable.md).

## Proof

The embedded copy is compact. A cover of it by countable open neighbourhoods
would have a finite subcover, making it countable. But its
[cardinality](../spaces/stone-cech-naturals/results/cardinality.md) is $2^{\mathfrak c}$. $\blacksquare$
