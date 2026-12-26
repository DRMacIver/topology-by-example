/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.CoverPowers
import all TopologyByExample.Theorems.CoverGames

/-!
# The degrees of sums and products for covers of finite and compact sets

A pair of nonempty spaces gives the same degree on the sum and on the product.
The product is a retract of the square of the sum. Conversely, each open set of
the sum yields an open rectangle and one can enlarge either trace by a point
before testing containment in a rectangle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal hiding univ
open Set Topology

namespace TopologyByExample.Cardinals

open CoverGames

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] {k : Kind}

private theorem product_le_sum (hk : k ≠ .point) (x : X) (y : Y) :
    coverDegree k (X × Y) ≤ coverDegree k (X ⊕ Y) := by
  let i : X × Y → Fin 2 → (X ⊕ Y) := fun p ↦ ![Sum.inl p.1, Sum.inr p.2]
  let f : (Fin 2 → X ⊕ Y) → X × Y := fun g ↦
    (Sum.elim id (fun _ ↦ x) (g 0), Sum.elim (fun _ ↦ y) id (g 1))
  have hi : Continuous i := by
    apply continuous_pi
    intro j
    fin_cases j
    · exact continuous_inl.comp continuous_fst
    · exact continuous_inr.comp continuous_snd
  have hf : Continuous f := by
    apply Continuous.prodMk
    · exact (continuous_id.sumElim continuous_const).comp (continuous_apply _)
    · exact (continuous_const.sumElim continuous_id).comp (continuous_apply _)
  exact (coverDegree_le_of_section hf hi fun _ ↦ rfl).trans (coverDegree_fin_le _ hk 2)

private theorem sum_target (hk : k ≠ .point) {s : Set (X × Y)} (hs : k.target s) :
    k.target (((fun p : X × Y ↦ Sum.inl p.1) '' s ∪
      (fun p ↦ Sum.inr p.2) '' s) : Set (X ⊕ Y)) := by
  cases k with
  | point => exact (hk rfl).elim
  | omega =>
    change s.Finite at hs
    exact (hs.image _).union (hs.image _)
  | compact =>
    change IsCompact s at hs
    exact (hs.image (continuous_inl.comp continuous_fst)).union
      (hs.image (continuous_inr.comp continuous_snd))

private theorem rect_target (hk : k ≠ .point) {s : Set (X ⊕ Y)} (hs : k.target s)
    (x : X) (y : Y) :
    k.target (insert x (Sum.inl ⁻¹' s) ×ˢ insert y (Sum.inr ⁻¹' s)) := by
  cases k with
  | point => exact (hk rfl).elim
  | omega =>
    change s.Finite at hs
    exact ((hs.preimage Sum.inl_injective.injOn).insert x).prod
      ((hs.preimage Sum.inr_injective.injOn).insert y)
  | compact =>
    change IsCompact s at hs
    exact ((IsClosedEmbedding.inl.isCompact_preimage hs).insert x).prod
      ((IsClosedEmbedding.inr.isCompact_preimage hs).insert y)

private theorem sum_le_product (hk : k ≠ .point) (x : X) (y : Y) :
    coverDegree k (X ⊕ Y) ≤ coverDegree k (X × Y) := by
  have hκ := aleph0_le_coverDegree k (X × Y)
  refine (coverDegree_le_iff hκ).mpr fun U ho hu ↦ ?_
  let R (u : Set (X ⊕ Y)) := (Sum.inl ⁻¹' u) ×ˢ (Sum.inr ⁻¹' u)
  have hcov : Covers k (R '' U) := by
    intro t ht
    obtain ⟨u, hm, hs⟩ := hu _ (sum_target hk ht)
    exact ⟨_, mem_image_of_mem R hm, fun p hp ↦
      ⟨hs (Or.inl (mem_image_of_mem _ hp)), hs (Or.inr (mem_image_of_mem _ hp))⟩⟩
  obtain ⟨V, hv, hm, hV⟩ := (coverDegree_le_iff hκ).mp le_rfl _ (by
    rintro _ ⟨u, h, rfl⟩
    exact ((ho _ h).preimage continuous_inl).prod ((ho _ h).preimage continuous_inr)) hcov
  obtain ⟨W, hw, he, rfl⟩ := lift_subfamily hv
  refine ⟨W, hw, he.trans hm, fun s hs ↦ ?_⟩
  obtain ⟨_, ⟨u, hum, rfl⟩, hsub⟩ := hV _ (rect_target hk hs x y)
  refine ⟨u, hum, ?_⟩
  rintro (a | b) h
  · exact (hsub (a := (a, y)) ⟨Or.inr h, Or.inl rfl⟩).1
  · exact (hsub (a := (x, b)) ⟨Or.inl rfl, Or.inr h⟩).2

/-- For nonempty spaces the sum and product have the same degree for
both the finite and the compact covering tests. -/
theorem coverDegree_sum_eq_prod (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    [Nonempty X] [Nonempty Y] (hk : k ≠ .point) :
    coverDegree k (X ⊕ Y) = coverDegree k (X × Y) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  exact le_antisymm (sum_le_product hk x y) (product_le_sum hk x y)

/-- The ω-Lindelöf degree of the sum of two nonempty spaces equals that of their product. -/
theorem omegaLindelofDegree_sum_eq_prod (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    [Nonempty X] [Nonempty Y] :
    omegaLindelofDegree (X ⊕ Y) = omegaLindelofDegree (X × Y) :=
  coverDegree_sum_eq_prod X Y (k := .omega) (by intro h; cases h)

/-- The k-Lindelöf degree of the sum of two nonempty spaces equals that of their product. -/
theorem kLindelofDegree_sum_eq_prod (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    [Nonempty X] [Nonempty Y] : kLindelofDegree (X ⊕ Y) = kLindelofDegree (X × Y) :=
  coverDegree_sum_eq_prod X Y (k := .compact) (by intro h; cases h)

/-- Multiplicity of coordinates has no effect on these two degrees. -/
theorem coverDegree_square (X : Type u) [TopologicalSpace X] (hk : k ≠ .point) :
    coverDegree k (X × X) = coverDegree k X := by
  rw [← coverDegree_fin X hk 1]
  exact coverDegree_homeomorph Homeomorph.finTwoArrow.symm

/-- The ω-Lindelöf degree of a square equals that of the space. -/
theorem omegaLindelofDegree_square (X : Type u) [TopologicalSpace X] :
    omegaLindelofDegree (X × X) = omegaLindelofDegree X :=
  coverDegree_square X (k := .omega) (by intro h; cases h)

/-- The k-Lindelöf degree of a square equals that of the space. -/
theorem kLindelofDegree_square (X : Type u) [TopologicalSpace X] :
    kLindelofDegree (X × X) = kLindelofDegree X :=
  coverDegree_square X (k := .compact) (by intro h; cases h)

end TopologyByExample.Cardinals
