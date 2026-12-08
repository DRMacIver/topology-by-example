---
name: Finite-dimensional second-countable regular spaces are countable-dimensional
kind: implication
hypotheses:
- finite-dimensional
- second-countable
- regular
conclusion: countable-dimensional
status: lean
lean: TopologyByExample.PolishSpaces.finiteDimensional_secondCountable_regular_countableDimensional
---
## Statement

Every [finite-dimensional](../properties/finite-dimensional.md), [second-countable](../properties/second-countable.md), [regular](../properties/regular.md) space is [countable-dimensional](../properties/countable-dimensional.md).

## Proof

Fix a countable open basis and enumerate all pairs $(A_m, C_m)$ of disjoint closed sets arising from basic closures inside basic open sets. Inside the complete metric space of separating sequences $g : X \to [0, 1]^{\mathbb{N}}$ with $g_m|_{A_m} = 0$ and $g_m|_{C_m} = 1$, covering dimension at most $n$ lets any $(n + 1)$-tuple of coordinates be perturbed into general position via a finite partition of unity so that the perturbed map stays bounded away from $(\frac{1}{2}, \dots, \frac{1}{2})$. By Baire category, there exists $g$ such that every point lies in at most $n$ of the closed partitions $L_m = g_m^{-1}(\{\frac{1}{2}\})$. Grouping points according to the finite set $F = \{m : x \in L_m\}$ partitions the space into countably many zero-dimensional subspaces. $\blacksquare$
