---
name: Dense singletons in Baire hyperconnected countable-dimensional spaces
kind: implication
hypotheses: [baire, hyperconnected, countable-dimensional]
conditions: [nonempty]
conclusion: has-generic-point
status: lean
lean: TopologyByExample.exists_dense_singleton_of_baire_preirreducible_countableDimensional
lean_proof: TopologyByExample.HasGenericPoint.iff_dense.mpr TopologyByExample.exists_dense_singleton_of_baire_preirreducible_countableDimensional
---
## Statement

Every nonempty [Baire](../properties/baire.md)
[hyperconnected](../properties/hyperconnected.md)
[countable-dimensional](../properties/countable-dimensional.md) space
has a dense singleton.

## Proof

Write $X$ as a countable union of zero-dimensional subspaces $A_n$.
By the Baire property, some $\overline{A_n}$ has nonempty interior.
Every nonempty open set is dense by hyperconnectedness, so
$\overline{A_n}=X$.

Any two nonempty relatively open sets in $A_n$ are traces of nonempty
opens in $X$. The intersection of those opens is itself nonempty and
open, so it meets $A_n$. Thus $A_n$ is hyperconnected. It is also
zero-dimensional, so it is
[indiscrete](connected-zero-dimensional-implies-indiscrete.md).
Every nonempty open set in $X$ therefore contains all of $A_n$.
Any point of $A_n$ gives a dense singleton. $\blacksquare$
