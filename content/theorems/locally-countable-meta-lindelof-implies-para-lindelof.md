---
name: Locally countable meta-Lindelöf spaces are para-Lindelöf
kind: implication
hypotheses: [locally-countable, meta-lindelof]
conclusion: para-lindelof
status: lean
lean: TopologyByExample.paraLindelof_of_locallyCountable
---
## Statement

Every [locally countable](../properties/locally-countable.md)
[meta-Lindelöf](../properties/meta-lindelof.md) space is
[para-Lindelöf](../properties/para-lindelof.md).

## Proof

Take a point-countable open refinement $\mathcal V$ of a given open cover.
For each point choose a countable neighbourhood $N$. The members of
$\mathcal V$ meeting $N$ are the union, over $y\in N$, of the countable
families of members containing $y$. Thus $\mathcal V$ is locally countable. $\blacksquare$
