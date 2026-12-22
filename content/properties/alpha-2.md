---
name: '$\alpha_{2}$'
role: secondary
cross_ids:
  pi-base: P000212
lean: TopologyByExample.Alpha.Space .two X
lean_invariant: TopologyByExample.Alpha.space_iff
forms:
  adjective: '$\alpha_{2}$'
  predicate: 'is $\alpha_{2}$'
  negation: 'is not $\alpha_{2}$'
  plural: 'are $\alpha_{2}$'
  plural_negation: 'are not $\alpha_{2}$'
---
## Definition

A countably infinite set *converges* to $x$ if every neighbourhood of
$x$ contains all but finitely many points of the set.

A space has property **$\alpha_{2}$** if, for every point $x$ and every sequence
$(S_n)_{n\in\mathbb N}$ of countably infinite sets converging
to $x$, there is a countably infinite set $A \subseteq \bigcup_n S_n$
converging to $x$ such that $S_n \cap A$ is infinite for every $n$.

## Motivation

Property $\alpha_2$ sits in the middle of Arhangel'skii's sheaf amalgamation hierarchy, strictly weaker than [$\alpha_{1.5}$](alpha-1-5.md) and [$\alpha_1$](alpha-1.md) and stronger than [$\alpha_3$](alpha-3.md) and [$\alpha_4$](alpha-4.md). Requiring the amalgamated sequence to meet every given sequence infinitely often is often the exact threshold needed in diagonalisation arguments for [Fréchet–Urysohn](frechet-urysohn.md) spaces and topological groups. In particular, $\alpha_2$ is closely tied to the productivity of convergence properties under countable products.
