---
name: Urysohn spaces are Hausdorff
kind: implication
hypotheses: [urysohn]
conclusion: t2
status: lean
lean: instance
cross_ids:
  pi-base: [T000032]
  mathlib: T25Space.t2Space
---
## Statement

Every [Urysohn](../properties/urysohn.md) space is Hausdorff.

## Proof

Let $x \ne y$, and let $U \ni x$ and $V \ni y$ be open sets with
$\overline{U} \cap \overline{V} = \emptyset$. Then
$U \cap V \subseteq \overline{U} \cap \overline{V} = \emptyset$. $\blacksquare$
