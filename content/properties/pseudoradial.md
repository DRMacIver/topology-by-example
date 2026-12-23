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

Pseudoradial spaces generalise [sequential](sequential.md) spaces by replacing ordinary sequences with well-ordered transfinite sequences, just as [radial](radial.md) spaces generalise [Fréchet–Urysohn](frechet-urysohn.md) spaces. They are precisely the quotients of [linearly orderable](linearly-orderable.md) spaces, and every sequential space and every radial space is pseudoradial. The class is central in the study of convergence properties and compact Hausdorff spaces where ordinary sequences are too short to detect closure.
