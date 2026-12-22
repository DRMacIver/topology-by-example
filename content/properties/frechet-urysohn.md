---
name: Fréchet–Urysohn
aliases: [Fréchet, Frechet-Urysohn]
cross_ids:
  pi-base: P000080
lean: FrechetUrysohnSpace X
lean_invariant: TopologyByExample.Homeomorph.frechetUrysohnSpace_iff
forms:
  adjective: Fréchet–Urysohn
  predicate: is Fréchet–Urysohn
  negation: is not Fréchet–Urysohn
  plural: are Fréchet–Urysohn
  plural_negation: are not Fréchet–Urysohn
---
## Definition

A space $X$ is **Fréchet–Urysohn** if for every set $A \subseteq X$ and every
point $x \in \overline{A}$ there is a sequence of points of $A$ converging to
$x$.

## Motivation

The Fréchet–Urysohn property captures spaces in which the closure of every subset is obtained in a single step by taking limits of convergent sequences. It sits strictly between [first countability](first-countable.md) and being [sequential](sequential.md), and implies [countable tightness](countable-tightness.md) as well as being [radial](radial.md). Unlike first countability, the Fréchet–Urysohn property is not preserved by finite products in general, making it a central object of study in convergence theory and function spaces.
