/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorUltrafilter.Biconnected
public import TopologyByExample.Theorems.CantorUltrafilter.Cdh
public import TopologyByExample.Theorems.CantorUltrafilter.Fixed
public import TopologyByExample.Theorems.CantorUltrafilter.Involutions
public import TopologyByExample.Theorems.CantorUltrafilter.Networks
public import TopologyByExample.Theorems.CantorUltrafilter.Orbits
public import TopologyByExample.Theorems.CantorUltrafilter.Partition
public import TopologyByExample.Theorems.CantorCopies
public import TopologyByExample.Theorems.CountableDispersionSet

/-!
# The ultrafilter closed extension of the Cantor set

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working
under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.CantorUltrafilter

open UltrafilterClosedExtension CompactTests

/-- Adjoin an open copy of the free ultrafilter topology to Cantor space. -/
abbrev Space := UltrafilterClosedExtension (ℕ → Bool) (hyperfilter ℕ)

theorem hyperconnected : PreirreducibleSpace Space := preirreducibleSpace

theorem t1 : T1Space Space := t1Space hyperfilter_le_cofinite

theorem biconnected : BiconnectedSpace Space :=
  biconnectedSpace hyperfilter_le_cofinite

theorem no_dispersion : ¬ HasDispersionPoint Space :=
  not_hasDispersionPoint hyperfilter_le_cofinite

/-- Deleting the natural numbers leaves the Cantor set. -/
theorem dispersion : HasCountableDispersionSet Space := by
  refine ⟨range (inr (R := ℕ → Bool) (F := hyperfilter ℕ)), countable_range _, ?_⟩
  rw [← UltrafilterClosedExtension.compl_range_inl, compl_compl]
  exact isClosedEmbedding_inl.isEmbedding.isTotallyDisconnected_range.mpr inferInstance

theorem fixed : FixedPointProperty Space := fixed_point hyperfilter_le_cofinite

theorem copy : ContainsCantorSet Space := ⟨_, isClosedEmbedding_inl.isEmbedding⟩

theorem hemicompact : Hemicompact Space :=
  hemicompact_iff.mpr ⟨fun _ ↦ univ, fun _ ↦ isCompact_univ, fun _ _ ↦ ⟨0, subset_univ _⟩⟩

theorem network : CountableKNetwork Space :=
  network_iff.mpr CountableKNetwork.of_secondCountable

theorem square : KCSquare Space :=
  (kc_square_iff hyperfilter_le_cofinite).mpr kcSquare_of_t2Space

private theorem gdelta_both : GDeltaSpace Space ∧ IsGδ (diagonal Space) := by
  have : T1Space Space := t1
  have h := closed_copy (isClosedEmbedding_inl (R := ℕ → Bool) (F := hyperfilter ℕ))
    (by rw [UltrafilterClosedExtension.compl_range_inl]; exact countable_range _)
  exact ⟨h.1.mpr GDeltaSpace.of_perfectlyNormal, h.2.mpr isClosed_diagonal.isGδ⟩

theorem gdelta : GDeltaSpace Space := gdelta_both.1

theorem gdelta_diagonal : IsGδ (diagonal Space) := gdelta_both.2

private theorem not_discrete : ¬ DiscreteTopology (ℕ → Bool) := fun _ ↦
  (infinite_univ (α := ℕ → Bool)) isCompact_univ.finite_of_discrete

theorem not_cdh : ¬ CountableDenseHomogeneousSpace Space :=
  fun h ↦ not_discrete ((cdh_iff hyperfilter_le_cofinite).mp h).2

theorem not_homogeneous : ¬ HomogeneousSpace Space :=
  fun h ↦ not_discrete ((homogeneity hyperfilter_le_cofinite).1.mp h)

theorem not_supported : ¬ StronglyLocallyHomogeneousSpace Space :=
  fun h ↦ not_discrete ((homogeneity hyperfilter_le_cofinite).2.mp h)

open Cardinal in
theorem size : #Space = 𝔠 := by
  let e : Space ≃ ((ℕ → Bool) ⊕ ℕ) :=
    { toFun := fun x ↦ match x with
        | .inl r => .inl r
        | .inr n => .inr n
      invFun := Sum.elim inl inr
      left_inv := by rintro (r | n) <;> rfl
      right_inv := by rintro (r | n) <;> rfl }
  rw [mk_congr e, mk_sum, mk_arrow, mk_bool, mk_nat, lift_id, lift_id, lift_id,
    two_power_aleph0, continuum_add_aleph0]

/-- Even a commuting sequence of involutions can fail to share a fixed
point, although every finite family of homeomorphisms does. -/
theorem involutions : ∃ e : ℕ → Space ≃ₜ Space,
    (∀ n, Involutive (e n)) ∧ (∀ m n, Function.Commute (e m) (e n)) ∧
    ¬ ∃ x, ∀ n, e n x = x := by
  refine no_common hyperfilter_le_cofinite (f := fun r k ↦ !(r k)) ?_ ?_ ?_
  · exact continuous_pi fun k ↦ continuous_of_discreteTopology.comp (continuous_apply k)
  · exact fun r ↦ funext fun k ↦ Bool.not_not (r k)
  intro r h
  have he : (!(r 0)) = r 0 := congrFun h 0
  cases h₀ : r 0 <;> simp [h₀] at he

end TopologyByExample.CantorUltrafilter
