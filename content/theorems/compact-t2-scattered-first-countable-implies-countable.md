---
name: First countable scattered compact Hausdorff spaces are countable
kind: implication
hypotheses:
- compact
- t2
- scattered
- first-countable
conclusion: countable
status: lean
lean: TopologyByExample.CompactHausdorff.compact_t2_scattered_firstCountable_countable
---
## Statement

Every [first countable](../properties/first-countable.md) [scattered](../properties/scattered.md) [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) space is [countable](../properties/countable.md).

## Proof

Let $E$ be the set of condensation points of $X$ (points having no countable open neighbourhood). Every compact set disjoint from $E$ is covered by finitely many countable open sets and is therefore countable. If $E$ were nonempty, scatteredness would give an isolated point $x \in E$, and regularity would yield an open neighbourhood $V$ of $x$ with $\overline{V} \cap E = \{x\}$. Since $X$ is first countable and $T_1$, $\{x\} = \bigcap_{n} G_n$ for open sets $G_n$; then $\overline{V} \setminus \{x\} = \bigcup_n (\overline{V} \setminus G_n)$ is a countable union of compact sets disjoint from $E$, so $\overline{V}$ is countable, contradicting $x \in E$. Hence $E = \emptyset$ and $X$ is countable. $\blacksquare$
