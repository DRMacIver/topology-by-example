/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.FreeBoolean.RetractRays
public import TopologyByExample.OpenProblems.Solutions.FreeBoolean.OkunevTamanoRays
public import TopologyByExample.OpenProblems.Solutions.FreeBoolean.Transfer
public import TopologyByExample.OpenProblems.Solutions.FreeBoolean.Linear
public import TopologyByExample.OpenProblems.Solutions.FreeBoolean.LindelofFactorizable

/-!
# Reznichenko's Lindelöf groups whose product is not `ℝ`-factorizable

We formalize E. Reznichenko's example (Theorem 5(2) of the paper cited below): two separable
Lindelöf Hausdorff topological groups `G₂` and `H₂` whose product `G₂ × H₂` is not
`ℝ`-factorizable (`exists_reznichenko_groups`). By Tkachenko's theorem, Lindelöf groups are
`ℝ`-factorizable, so `G₂` and `H₂` are `ℝ`-factorizable. The product is not `ℝ₃`-factorizable
either, as a paratopological group.

The construction: by a theorem of Okunev and Tamano there are disjoint sets `A`, `B` of reals such
that every finite power of the real line with the points outside `A` (respectively `B`) made
isolated is Lindelöf, and the complement `C` of `A ∪ B` is dense and uncountable. Put `L = A ∪ C`
and `R = B ∪ C`; let `L(A]` be `L` with the left rays `(-∞, c] ∩ L`, `c ∈ C`, made open, and `R[B)`
be `R` with the right rays `[c, ∞) ∩ R`, `c ∈ C`, made open. Then `G₂ = B(L(A])` and
`H₂ = B(R[B))` are the free Boolean topological groups over these spaces. Their finite powers are
Lindelöf, so the groups are Lindelöf; each space is a retract of its free Boolean group
(Gartside, Reznichenko and Sipacheva); and the function `(x, y) ↦ [y < x]` on `L(A] × R[B)` is
continuous but does not factor separately through spaces with a countable network, because `C` is
uncountable. This rules out `ℝ`-factorizability of the product.

## Main results

* `isRThreeFactorizableParatop_of_isRFactorizableGroup`: an `ℝ`-factorizable topological group is
  `ℝ₃`-factorizable as a paratopological group.
* `exists_reznichenko_groups`: the example.

## References

* E. Reznichenko, *The product of Lindelöf groups and R-factorizability*, arXiv:2303.06369 (v4,
  2023), Theorem 5, Propositions 1–4, Corollaries 1–3.
* O. Okunev, K. Tamano, *Lindelöf powers and products of function spaces*, Proc. Amer. Math. Soc.
  124 (1996), 2905–2916.
* P. M. Gartside, E. A. Reznichenko, O. V. Sipacheva, *Mal'tsev and retral spaces*, Topology Appl.
  80 (1997), 115–129.
* M. G. Tkachenko, *Subgroups, quotient groups and products of R-factorizable groups*, Topology
  Proc. 16 (1991), 201–231 (Lindelöf groups are `ℝ`-factorizable); A. Arhangel'skii,
  M. Tkachenko, *Topological Groups and Related Structures*, 2008, Theorem 8.1.6.

Reznichenko's paper was read in full, as were the relevant parts of the papers of Okunev and
Tamano (pp. 2905–2910) and of Gartside, Reznichenko and Sipacheva (Theorem 7, version 2). The
formal proof departs from the published route in four places, each explained in the file
concerned: the retractions are found by a binary search (`RetractCut.lean`); the half graph is
handled by a direct counting argument instead of an embedding into the Sorgenfrey line
(`Obstruction.lean`); the Lindelöf property of the finite powers is proved by an open-cover and
Cantor-scheme argument instead of the theorems of Baturov and Przymusiński used by Okunev and
Tamano, and only finite powers are treated (`OkunevTamano.lean`); and Tkachenko's theorem is proved
through a countable group filter basis instead of Guran's embedding (`LindelofFactorizable.lean`),
whose textbook proof was not read.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologicalSpace
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.FreeBoolean

/-- An `ℝ`-factorizable topological group is `ℝ₃`-factorizable as a paratopological group: a
second-countable Hausdorff topological group is a regular `T₁` paratopological group. -/
theorem isRThreeFactorizableParatop_of_isRFactorizableGroup {G : Type} [Group G]
    [TopologicalSpace G] (h : IsRFactorizableGroup G) : IsRThreeFactorizableParatop G := by
  intro f hf
  obtain ⟨H, _, _, π, g, hH, hT2, hsc, hπ, hs, hg, hfg⟩ := h f hf
  exact ⟨H, _, _, π, g, continuous_mul, inferInstance, inferInstance, hsc, hπ, hs, hg, hfg⟩

/-- **Reznichenko's example** (Theorem 5(2) of arXiv:2303.06369). There are separable Lindelöf
Hausdorff topological groups `G` and `H`, both `ℝ`-factorizable, such that `G × H` is neither
`ℝ`-factorizable nor, as a paratopological group, `ℝ₃`-factorizable. -/
theorem exists_reznichenko_groups :
    ∃ (G H : Type) (_ : Group G) (_ : Group H) (_ : TopologicalSpace G)
      (_ : TopologicalSpace H),
      IsTopologicalGroup G ∧ T2Space G ∧ SeparableSpace G ∧ LindelofSpace G ∧
        IsRFactorizableGroup G ∧
      IsTopologicalGroup H ∧ T2Space H ∧ SeparableSpace H ∧ LindelofSpace H ∧
        IsRFactorizableGroup H ∧
      ¬ IsRFactorizableGroup (G × H) ∧ ¬ IsRThreeFactorizableParatop (G × H) := by
  obtain ⟨A, B, hAB, hA, hB, -, hunc⟩ := exists_okunevTamano_partition
  -- `L = A ∪ C` misses `B`, and `R = B ∪ C` misses `A`
  have hL : Dense (A ∪ (A ∪ B)ᶜ)ᶜ := hB.dense.mono fun x hx hxL => by
    rcases hxL with h | h
    · exact Set.disjoint_left.1 hAB h hx
    · exact h (Or.inr hx)
  have hR : Dense (B ∪ (A ∪ B)ᶜ)ᶜ := hA.dense.mono fun x hx hxR => by
    rcases hxR with h | h
    · exact Set.disjoint_left.1 hAB hx h
    · exact h (Or.inl hx)
  let X := LeftRays (A ∪ (A ∪ B)ᶜ) ((A ∪ (A ∪ B)ᶜ) \ A)
  let Y := RightRays (B ∪ (A ∪ B)ᶜ) ((B ∪ (A ∪ B)ᶜ) \ B)
  have : ZeroDimensionalSpace X := RaySpace.zeroDimensionalSpace hL
  have : ZeroDimensionalSpace Y := RaySpace.zeroDimensionalSpace (α := ℝᵒᵈ) hR
  have hXL : LindelofSpace (FreeBoolean X) := FreeBoolean.lindelofSpace fun n =>
    lindelofSpace_pi_leftRays hA subset_union_left disjoint_sdiff_left (Fin n)
  have hYL : LindelofSpace (FreeBoolean Y) := FreeBoolean.lindelofSpace fun n =>
    lindelofSpace_pi_rightRays hB subset_union_left disjoint_sdiff_left (Fin n)
  have hS : ¬ ((A ∪ (A ∪ B)ᶜ) ∩ (B ∪ (A ∪ B)ᶜ)).Countable := by
    rw [reznichenko_inter hAB]; exact hunc
  have hT : ∀ c ∈ (A ∪ (A ∪ B)ᶜ) ∩ (B ∪ (A ∪ B)ᶜ),
      c ∈ (A ∪ (A ∪ B)ᶜ) \ A ∧ c ∈ (B ∪ (A ∪ B)ᶜ) \ B := by
    intro c hc
    rw [reznichenko_sdiff_left, reznichenko_sdiff_right]
    rw [reznichenko_inter hAB] at hc
    exact ⟨hc, hc⟩
  exact ⟨FreeBoolean X, FreeBoolean Y, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, inferInstance, inferInstance, hXL, isRFactorizableGroup_of_lindelofSpace,
    inferInstance, inferInstance, inferInstance, hYL, isRFactorizableGroup_of_lindelofSpace,
    not_isRFactorizableGroup_freeBoolean_rays hL hR hS hT,
    not_isRThreeFactorizableParatop_freeBoolean_rays hL hR hS hT⟩

end TopologyByExample.FreeBoolean
