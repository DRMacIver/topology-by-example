---
name: Reznichenko property
aliases: [Weakly Fréchet–Urysohn]
role: secondary
lean: (TopologyByExample.ReznichenkoSpace X)
lean_invariant: TopologyByExample.ReznichenkoSpace.invariant
forms:
  noun: the Reznichenko property
  predicate: has the Reznichenko property
  negation: does not have the Reznichenko property
  plural: have the Reznichenko property
  plural_negation: do not have the Reznichenko property
---
## Definition

A space $X$ has the **Reznichenko property** if, whenever
$A\subseteq X$ and $x\in\overline A\setminus A$, there is a sequence
$(F_n)_{n\in\mathbb N}$ of pairwise disjoint finite subsets of $A$
such that every neighbourhood of $x$ meets all but finitely many $F_n$.

## Motivation

The Reznichenko property strengthens [countable tightness](../theorems/reznichenko-implies-countable-tightness.md) by arranging the approximating points of a set in disjoint finite blocks, almost all of which meet any given neighbourhood of the limit. It holds in every [T₁ Fréchet–Urysohn](../theorems/frechet-urysohn-t1-implies-reznichenko.md) space, where the blocks can be single terms of a convergent sequence, and in every space with the [Pytkeev property](../theorems/pytkeev-implies-reznichenko.md). It implies the [T₁](../theorems/reznichenko-implies-t1.md) axiom.
