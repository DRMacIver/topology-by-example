---
name: Every finite space is well-filtered
kind: implication
hypotheses: [finite]
conclusion: well-filtered
status: lean
lean: TopologyByExample.finite_wellFilteredSpace
---
## Statement

Every [finite](../properties/finite.md) topological space is [well-filtered](../properties/well-filtered.md).

## Proof

In a finite space $X$, any nonempty filtered family $\mathcal{K}$ of subsets is finite. By induction on the size of $\mathcal{K}$, directedness under reverse inclusion yields a minimum member $K_0 \in \mathcal{K}$ contained in every member of $\mathcal{K}$. Hence $K_0 = \bigcap \mathcal{K}$, so whenever $\bigcap \mathcal{K} \subseteq U$ we have $K_0 \subseteq U$. $\blacksquare$
