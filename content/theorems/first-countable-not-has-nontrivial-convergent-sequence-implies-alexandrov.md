---
name: Every first-countable space with no nontrivial convergent sequence is Alexandrov
kind: implication
hypotheses: [first-countable, ~has-nontrivial-convergent-sequence]
conclusion: alexandrov
status: lean
lean: TopologyByExample.firstCountable_not_hasNontrivialConvergentSequence_alexandrov
---
## Statement

Every [first-countable](../properties/first-countable.md) topological space that does not [have a nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md) is [Alexandrov](../properties/alexandrov.md).

## Proof

As above, every point $x \in X$ has a finite open neighbourhood $U_0$. Given any family $\mathcal{S}$ of open sets containing $x$, the collection $\{U_0 \cap W : W \in \mathcal{S}\}$ consists of subsets of the finite set $U_0$ and is therefore finite. Its intersection $U_0 \cap \bigcap \mathcal{S}$ is thus a finite intersection of open sets, hence an open neighbourhood of $x$ contained in $\bigcap \mathcal{S}$. $\blacksquare$
