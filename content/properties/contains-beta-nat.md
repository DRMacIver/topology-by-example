---
name: Contains a copy of $\beta\mathbb{N}$
aliases: [Contains βN]
role: secondary
lean: TopologyByExample.ContainsBetaNat X
lean_invariant: TopologyByExample.Homeomorph.containsBetaNat_iff
forms:
  noun: a copy of $\beta\mathbb{N}$
  predicate: contains a copy of $\beta\mathbb{N}$
  negation: does not contain a copy of $\beta\mathbb{N}$
  plural: contain a copy of $\beta\mathbb{N}$
  plural_negation: do not contain a copy of $\beta\mathbb{N}$
---
## Definition

A space $X$ **contains a copy of $\beta\mathbb{N}$** if there is a topological
embedding of the [Stone–Čech compactification of the natural numbers](../spaces/stone-cech-naturals/index.md)
$\beta\mathbb{N}$ into $X$.

## Motivation

Containing a copy of $\beta\mathbb{N}$ is a strong obstruction to convergence properties: since $\beta\mathbb{N}$ has no nontrivial convergent sequences and has cardinality $2^{\mathfrak{c}}$, no [sequential](sequential.md) or [first countable](first-countable.md) space can contain it. In the study of compact Hausdorff spaces, spaces that do not contain $\beta\mathbb{N}$ (such as Rosenthal compacta) behave much more tamely than general compacta.
