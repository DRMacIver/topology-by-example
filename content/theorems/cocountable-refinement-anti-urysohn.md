---
name: Anti-Urysohn spaces after countable deletions
kind: transfer
operator: cocountable-refinement
clauses:
  - [~arg1.anti-urysohn, result.has-isolated-point, result.anti-urysohn]
  - [~result.anti-urysohn, arg1.anti-urysohn]
status: lean
lean: TopologyByExample.CocountableRefinement.antiUrysohn
lean_proof: >-
  ⟨fun h ↦ or_iff_not_imp_left.mpr TopologyByExample.CocountableRefinement.antiUrysohn,
  fun h ↦ TopologyByExample.CocountableRefinement.of_antiUrysohn⟩
---
## Statement

If the [cocountable refinement](../operators/cocountable-refinement.md)
of $X$ is [anti-Urysohn](../properties/anti-urysohn.md), then so is
$X$. Conversely, if $X$ is anti-Urysohn and its refinement has
[no isolated points](../properties/has-isolated-point.md), then the
refinement is anti-Urysohn.

## Proof

The first implication follows from
[preservation by continuous images](continuous-image-anti-urysohn.md)
applied to the identity map.

For the converse, every nonempty open set of $X$ is uncountable,
since otherwise deleting all but one of its points would isolate a
point in the refinement. Choose nonempty basic refined open sets
$U\setminus C$ and $V\setminus D$ inside the two given open sets,
where $U,V$ are open in $X$ and $C,D$ are countable.
Take $x\in\overline U\cap\overline V$ in the original topology.

Every basic refined neighbourhood $W\setminus E$ of $x$ meets both
chosen sets. Indeed, $W\cap U$ and $W\cap V$ are nonempty and open
in $X$, so deleting $C\cup D\cup E$ leaves a point of each.
Thus $x$ belongs to both refined closures. $\blacksquare$
