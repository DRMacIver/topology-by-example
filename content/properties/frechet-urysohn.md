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

In a Fréchet–Urysohn space every point in the closure of a set is the limit of a sequence from the set, so closures are found in one step. The property lies between [first countability](../theorems/first-countable-implies-frechet-urysohn.md) and being [sequential](../theorems/frechet-urysohn-implies-sequential.md), where the process may have to be repeated. The [sequential fan](../spaces/sequential-fan/index.md) is Fréchet–Urysohn but not first countable, and the [Arens space](../spaces/arens-space/index.md) is sequential but not Fréchet–Urysohn.
