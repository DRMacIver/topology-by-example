---
name: Lindelöf Σ-spaces with closed countable subsets
kind: implication
hypotheses: [lindelof-sigma, countable-sets-closed]
conclusion: countable
status: lean
lean: TopologyByExample.LindelofSigma.countable
---
## Statement

A [Lindelöf Σ-space](../properties/lindelof-sigma.md) in which [every countable set is closed](../properties/countable-sets-closed.md)
is [countable](../properties/countable.md).

## Proof

Fix a member $K$ of the compact cover. For each member of $\mathcal N$
that is not contained in $K$, choose a point in that member outside $K$.
The chosen points form a countable closed set, so their complement
contains some member of $\mathcal N$ covering $K$. That member equals
$K$, since every member extending outside $K$ meets the chosen set.
Thus the compact cover itself is countable, and
[each compact set is finite](countable-sets-closed-implies-anticompact.md). $\blacksquare$
