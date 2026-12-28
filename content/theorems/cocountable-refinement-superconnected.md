---
name: Superconnected spaces after countable deletions
kind: transfer
operator: cocountable-refinement
clauses:
  - [~arg1.superconnected, result.has-isolated-point, result.superconnected]
  - [~result.superconnected, arg1.superconnected]
status: lean
lean: TopologyByExample.CocountableRefinement.superconnected
lean_proof: >-
  ⟨fun h ↦ or_iff_not_imp_left.mpr TopologyByExample.CocountableRefinement.superconnected,
  fun h ↦ TopologyByExample.CocountableRefinement.of_superconnected⟩
---
## Statement

If the [cocountable refinement](../operators/cocountable-refinement.md)
of $X$ is [superconnected](../properties/superconnected.md), then so
is $X$. Conversely, if $X$ is superconnected and the refinement has
[no isolated points](../properties/has-isolated-point.md), then the
refinement is superconnected.

## Proof

The original space is a
[continuous image](continuous-image-superconnected.md) of the refinement.

For the converse take a finite nonempty family of nonempty refined
open sets. In each choose a nonempty basic set $U_i\setminus C_i$
with $U_i$ open in $X$ and $C_i$ countable. Choose $x$ in the
intersection of the closures of the $U_i$ in $X$. Every nonempty
open set of $X$ is uncountable, since a countable one would give
isolated points in the refinement. Thus for each basic refined
neighbourhood $W\setminus E$ of $x$, each nonempty open intersection
$W\cap U_i$ has a point outside $E\cup C_i$. So $x$ lies in all the
required refined closures. $\blacksquare$
