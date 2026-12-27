/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PowerRowsCardinal
public import TopologyByExample.Spaces.PowerRowsCategory
public import TopologyByExample.Spaces.PowerRowsSequence
public import TopologyByExample.Spaces.PowerRowsSpread
public import TopologyByExample.Spaces.PowerRowsCountable
public import TopologyByExample.Spaces.PowerRowsInfinite
public import TopologyByExample.Spaces.PowerRowsVariations
import TopologyByExample.Spaces.MooreLSpace.HereditarilyLindelof
import all TopologyByExample.Spaces.WideMenger
import all TopologyByExample.Spaces.WideLindelof
import TopologyByExample.Theorems.GDeltaProperties

/-!
# Examples from powers of the rows of a large Cantor cube

Choose the simultaneous and finite-variation matrices under CH.
Their spaces are distinguished by both the diagonal and countable ω-subcovers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Cardinal Topology TopologicalSpace

namespace TopologyByExample.PowerRows

open WideLindelof CoverGames

/-- A choice of rows prepared for simultaneous decisions. -/
noncomputable def simultaneousMatrix (ch : continuum.{0} = ℵ₁) : Matrix :=
  (exists_prepared ch).choose

theorem prepared_ch (ch : continuum.{0} = ℵ₁) : Prepared (simultaneousMatrix ch) :=
  (exists_prepared ch).choose_spec

/-- A choice of rows admitting finite variations. -/
noncomputable def variationMatrix (ch : continuum.{0} = ℵ₁) : Matrix :=
  (exists_matrix_with_variations ch).choose

theorem variations_ch (ch : continuum.{0} = ℵ₁) : (variationMatrix ch).HasVariations :=
  (exists_matrix_with_variations ch).choose_spec

variable (m : Matrix) (A : Type)

/-- A power indexed by a singleton is the row space itself. -/
noncomputable def one [Nonempty A] [Subsingleton A] : (A → m.space) ≃ₜ m.space where
  toFun := fun f ↦ f (Classical.arbitrary A)
  invFun := fun x _ ↦ x
  left_inv f := funext fun j ↦ congrArg f (Subsingleton.elim _ j)
  right_inv _ := rfl
  continuous_toFun := continuous_apply _
  continuous_invFun := continuous_pi fun _ ↦ continuous_id

theorem single_hereditary [Nonempty A] [Subsingleton A] :
    HereditarilyLindelofSpace (A → m.space) := by
  have := m.hereditary
  exact (one m A).isInducing.hereditarilyLindelofSpace

theorem single_menger [Nonempty A] [Subsingleton A] (h : m.HasVariations) :
    Wins .point .fin .sequence (A → m.space) :=
  (wins_iff (one m A)).mpr h.menger

theorem variation_not_omega [Nonempty A] (h : m.HasVariations) :
    ¬CountableSubcover .omega (A → m.space) :=
  fun hc ↦ not_omega h (hc.of_retract (constants m A).continuous
    (continuous_apply (Classical.arbitrary A)) fun _ ↦ rfl)

private theorem diagonal_cover {V : Set (m.space × m.space)}
    (ho : IsOpen V) (hd : diagonal m.space ⊆ V) :
    ∃ D : Set Column, D.Countable ∧
      ∀ x y : m.space, (∀ d ∈ D, x.val d = y.val d) → (x, y) ∈ V := by
  classical
  have := m.hereditary
  have hc (x : m.space) : ∃ E : Finset Column, cylinderAt x E ×ˢ cylinderAt x E ⊆ V := by
    obtain ⟨U, W, hu, hw, hxu, hxw, hs⟩ := isOpen_prod_iff.mp ho x x (hd rfl)
    obtain ⟨E, he⟩ := cylinder (hu.inter hw) (show x ∈ U ∩ W from ⟨hxu, hxw⟩)
    exact ⟨E, fun _ h ↦ hs ⟨(he _ h.1).1, (he _ h.2).2⟩⟩
  choose E he using hc
  obtain ⟨S, hs, hh⟩ := isLindelof_univ.elim_countable_subcover
    (fun x ↦ cylinderAt x (E x)) (fun x ↦ cylinderAt_open _ _)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, fun _ _ ↦ rfl⟩)
  refine ⟨⋃ x ∈ S, (E x : Set Column), hs.biUnion fun x _ ↦ (E x).countable_toSet,
    fun x y h ↦ ?_⟩
  obtain ⟨z, hz, hx⟩ := mem_iUnion₂.mp (hh (mem_univ x))
  exact he z ⟨hx, fun d hdz ↦ (h d (mem_iUnion₂.mpr ⟨z, hz, hdz⟩)).symm.trans (hx d hdz)⟩

theorem variation_not_diagonal [Nonempty A] (h : m.HasVariations) :
    ¬IsGδ (diagonal (A → m.space)) := by
  intro hd
  have hh := gdeltaDiagonal_of_injective (constants m A).continuous (constants m A).injective hd
  obtain ⟨V, ho, hv⟩ := hh.eq_iInter_nat
  choose D hc hs using fun n ↦ diagonal_cover m (ho n)
    (show diagonal m.space ⊆ V n from hv.symm ▸ iInter_subset V n)
  obtain ⟨x, hx⟩ := outside (countable_iUnion hc)
  obtain ⟨v, w, hn, he⟩ := flip h (countable_iUnion hc) hx
  have heq : (v, w) ∈ ⋂ n, V n := mem_iInter.mpr fun n ↦
    hs n v w fun d hd ↦ he d (mem_iUnion.mpr ⟨n, hd⟩)
  rw [← hv] at heq
  exact hn (congrArg (fun u : m.space ↦ u.val x) (show v = w from heq))

theorem large_power (ch : continuum.{0} = ℵ₁) (ha : #A = 𝔠) :
    #(A → m.space) = 2 ^ 𝔠 := by
  simp only [mk_arrow, lift_id, size m ch, ha]
  rw [show 𝔠 ^ 𝔠 = (2 ^ ℵ₀) ^ 𝔠 from rfl, ← power_mul, aleph0_mul_continuum]

/-- One factor already has uncountable π-character. -/
theorem not_piCharacter_row : ¬ CountablePiCharacter m.space :=
  fun h ↦ not_piCharacter m Unit ((CountablePiCharacter.congr (one m Unit)).mpr h)

/-- Clopen cylinders form a basis on the rows themselves. -/
theorem zeroDimensional_row : ZeroDimensionalSpace m.space :=
  zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal

end TopologyByExample.PowerRows
