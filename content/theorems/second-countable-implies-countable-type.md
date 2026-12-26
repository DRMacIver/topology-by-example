---
name: Second countable spaces are of countable type
kind: implication
hypotheses: [second-countable]
conclusion: countable-type
status: lean
lean: TopologyByExample.CountableTypeSpace.of_secondCountable
---
## Statement

Every [second countable](../properties/second-countable.md) space is
[of countable type](../properties/countable-type.md).

## Proof

Take a countable base and a compact set $K$. The finite unions of
basic open sets covering $K$, including the empty union when $K$ is empty,
form a countable outer base. Indeed, given an open set $U$ containing $K$,
the basic open sets contained in $U$ cover $K$ and finitely many suffice. $\blacksquare$
