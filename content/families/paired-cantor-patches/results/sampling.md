---
name: 'Reducing to countable lists'
order: 3
status: lean
lean: TopologyByExample.TwinPatches.System.sample
---
## Statement

Every nonempty $A\subseteq X$ has a sequence of members $x_i$
such that $\overline{\{p(x_i):i\in\mathbb N\}}=\overline{p[A]}$.

## Proof

The subspace $p[A]$ of the Cantor space has a countable base.
Choose a countable dense subset, list it with repetitions as needed,
and take one preimage in $A$ of each term. $\blacksquare$
