---
name: The countable chain condition implies the weak Lindelöf property
kind: implication
hypotheses: [countable-chain-condition]
conclusion: weakly-lindelof
status: lean
lean: TopologyByExample.WeaklyLindelofSpace.of_ccc
cross_ids:
  pi-base: [T000129]
---
## Statement

Every space satisfying the [countable chain condition](../properties/countable-chain-condition.md)
is [weakly Lindelöf](../properties/weakly-lindelof.md).

## Proof

Let $\mathcal U$ be an open cover. Choose a maximal pairwise disjoint
family $\mathcal D$ of nonempty open sets each contained in some member
of $\mathcal U$. Such a family exists by Zorn's lemma, since the union
of a chain of such families is again such a family.

The union of $\mathcal D$ is dense. Otherwise some nonempty open set
misses it, and intersecting that set with a member of $\mathcal U$ that
meets it yields a further member we could add to $\mathcal D$.
The countable chain condition makes $\mathcal D$ countable. Choosing one
member of $\mathcal U$ containing each member of $\mathcal D$ gives the
desired countable subfamily. $\blacksquare$
