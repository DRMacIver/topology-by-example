---
name: Lindelöfness from collectionwise normality and two covering properties
kind: implication
hypotheses: [weakly-lindelof, collectionwise-normal, meta-lindelof]
conclusion: lindelof
status: lean
lean: TopologyByExample.WeaklyLindelofSpace.lindelof_of_collectionwise_meta
---
## Statement

Every [weakly Lindelöf](../properties/weakly-lindelof.md),
[collectionwise normal](../properties/collectionwise-normal.md),
[meta-Lindelöf](../properties/meta-lindelof.md) space is Lindelöf.

## Proof

For a given open cover choose a point-countable open refinement $\mathcal V$.
By Zorn's lemma take a maximal set $A$ meeting each member of $\mathcal V$
in at most one point. The union of any chain of such sets still has the
required property, since any two of its points belong to a common set in the chain.

The family $(\overline{\{a\}})_{a\in A}$ is discrete. Indeed a member of
$\mathcal V$ meeting $\overline{\{a\}}$ contains $a$, and each point lies in
some member. Take a [discrete open expansion](collectionwise-normal-discrete-open-expansions.md).
Its members are distinct and nonempty, so [local finiteness makes their number
countable](weakly-lindelof-locally-finite-countable.md).

Thus $A$ is countable and only countably many members of $\mathcal V$ meet $A$.
They cover the space, since an uncovered point could be added to $A$. For each
of them choose a containing member of the original cover. $\blacksquare$
