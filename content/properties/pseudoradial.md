---
name: Pseudoradial
role: secondary
cross_ids:
  pi-base: P000173
lean: TopologyByExample.RadialMore.Pseudo X
lean_invariant: TopologyByExample.RadialMore.pseudo_iff
forms:
  adjective: pseudoradial
  predicate: is pseudoradial
  negation: is not pseudoradial
  plural: are pseudoradial
  plural_negation: are not pseudoradial
---
## Definition

Call $A\subseteq X$ *radially closed* if it contains every limit of
every transfinite sequence in $A$. Such a sequence is indexed by a
nonempty well-ordered set, and converges to $x$ if every neighbourhood
of $x$ contains a tail of the sequence.

A space is **pseudoradial** if every radially closed subset is closed.
Thus whenever $A$ is not closed, some point of $\overline A\setminus A$
is a limit of a transfinite sequence in $A$. In a [radial](radial.md)
space this holds for every point of $\overline A\setminus A$.

## Motivation

In a pseudoradial space closed sets are detected by convergent transfinite sequences. The notion extends [sequential](../theorems/sequential-implies-pseudoradial.md) spaces to longer sequences, just as [radial](../theorems/radial-implies-pseudoradial.md) spaces extend the Fréchet–Urysohn ones. The [one-point extension of $\omega_1$](../spaces/omega-one-plus-one/index.md) is pseudoradial but not sequential, because no ordinary sequence of smaller ordinals converges to its last point. The [Tychonoff plank](../spaces/tychonoff-plank/index.md) is pseudoradial but not radial. A [countable pseudoradial space is sequential](../theorems/pseudoradial-countable-implies-sequential.md).
