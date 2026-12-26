---
name: Open sets defined by avoidance
status: lean
lean: TopologyByExample.MarkedScottSum.isOpen_disjoint
order: 4
---
## Statement

Suppose $B\subseteq C$ and $S\cap B$ is compact for each $S\in P_A$.
Then $\{S\in P_A:S\cap B=\varnothing\}$ is open in $P_A$.

## Proof

The set is upward closed in reverse inclusion. Let $\mathcal D$ be a
nonempty directed family in $P_A$ all of whose members meet $B$.
The nonempty compact sets $S\cap B$ for $S\in\mathcal D$ are closed
in $C$. Every finite intersection contains another of these sets,
so the whole intersection contains a point $b$. The support $\{b\}$
is an upper bound of $\mathcal D$. Any supremum of $\mathcal D$ must
therefore contain $b$, as required for
[Scott openness](../../../glossary/scott-topology.md). $\blacksquare$
