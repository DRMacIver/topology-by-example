---
name: Open Coloring Axiom
abbreviation: '$\mathsf{OCA}$'
negation: $\mathsf{OCA}$ fails
consistency: 'Consistent together with $\mathsf{MA}(\aleph_1)$ and $\mathfrak{c} = \aleph_2$ via proper forcing (Todorčević 1989); its negation follows from $\mathrm{CH}$ (and also from $\mathsf{MA}(\aleph_1)$ together with the existence of an NSV ccc tower). Both are consistent relative to ZFC. Our formalisation currently certifies the consistency of $\mathsf{OCA}$ only relative to a supercompact cardinal, by deriving it from $\mathsf{PFA}$; relative to ZFC alone it certifies that the restriction of $\mathsf{OCA}$ to sets of size $\aleph_1$ is independent.'
lean: TopologyByExample.SetTheory.OCA
references:
- source: todorcevic-1989-partition
  locator: Chapter 8
  note: consistency of the Open Coloring Axiom
- source: nyikos-soukup-velickovic-1995
  locator: Theorem 1.1, p. 13
  note: application of $\mathsf{OCA}$ to rule out completely normal $\gamma\mathbb{N}$-spaces
---
## Statement

The **Open Coloring Axiom** ($\mathsf{OCA}$) states that for every separable metric space $X$ and every symmetric open subset $K_0 \subseteq X \times X$, either there exists an uncountable subset $H \subseteq X$ such that $(x, y) \in K_0$ for all distinct $x, y \in H$, or $X$ can be covered by countably many subsets $C_n$ ($n \in \mathbb{N}$) such that $(x, y) \notin K_0$ for all distinct $x, y \in C_n$.
