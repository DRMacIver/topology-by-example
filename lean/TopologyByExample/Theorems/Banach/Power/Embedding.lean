/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Power.Retract
public import TopologyByExample.Cardinals.DistanceCoordinates
public import Mathlib.Analysis.Normed.Module.RCLike.Real

/-!
# Embedding Banach products into powers

An ordinary embedding may use many small target coordinates for one
large factor. In contrast, a retraction bounds each source density by
the density of the target factor alone.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Cardinal TopologicalSpace

namespace TopologyByExample.Banach

open Cardinals

universe u v w z

variable {I : Type u} {J : Type v} {X : I → Type w} {F : Type z}
  [∀ i, NormedAddCommGroup (X i)] [∀ i, NormedSpace ℝ (X i)] [∀ i, CompleteSpace (X i)]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]

theorem RetractsFrom.embedding {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (h : RetractsFrom X Y) : ∃ e : X → Y, IsEmbedding e := by
  obtain ⟨e, _, he, _⟩ := h
  exact ⟨e, he⟩

theorem exists_isometry_real (F : Type*) [NormedAddCommGroup F] [NormedSpace ℝ F]
    [Nontrivial F] : ∃ g : ℝ → F, Isometry g := by
  obtain ⟨x, hx⟩ := exists_norm_eq F (show (0 : ℝ) ≤ 1 from zero_le_one)
  refine ⟨fun t ↦ t • x, Isometry.of_dist_eq fun t s ↦ ?_⟩
  simp [dist_eq_norm, ← sub_smul, norm_smul, hx]

private theorem embed_small_power {K : Type u} (hj : ¬ FiniteDimensional ℝ (J → F))
    (hc : lift.{v} (card K) ≤ lift.{u} (card J)) :
    ∃ g : (K → F) → J → F, IsEmbedding g := by
  have := (infiniteDimensional_power_iff.mp hj).2.1
  exact ((retractsFrom_power_iff hj).mpr ⟨hc, fun _ ↦ le_rfl⟩).embedding

/-- A Banach space embeds in a power of infinite total dimension if
the number of coordinates or the factor density is large enough. -/
theorem embeds_power_of_density {E : Type w} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E] (hj : ¬ FiniteDimensional ℝ (J → F))
    (h : lift.{v} (density E) ≤ lift.{w} (card J) ∨
      lift.{z} (density E) ≤ lift.{w} (density F)) :
    ∃ f : E → J → F, IsEmbedding f := by
  obtain ⟨_, _, _⟩ := infiniteDimensional_power_iff.mp hj
  rcases h with h | h
  · have hc : lift.{v} (card (J × ℕ)) ≤ lift.{v} (card J) := by
      rw [card_eq_mk, mk_prod_nat_eq_card]
    obtain ⟨a, ha⟩ := embed_small_power hj hc
    rw [← mk_prod_nat_eq_card] at h
    obtain ⟨f, hf⟩ := exists_embedding_real_power h
    obtain ⟨g, hg⟩ := exists_isometry_real F
    exact ⟨_, ha.comp ((IsEmbedding.piMap fun _ ↦ hg.isEmbedding).comp hf)⟩
  have hc : lift.{v} (card ℕ) ≤ lift.{0} (card J) := by
    rw [card_eq_mk, mk_nat, lift_aleph0, lift_uzero]
    exact aleph0_le_card _
  obtain ⟨a, ha⟩ := embed_small_power hj hc
  obtain ⟨f, hf⟩ := (retractsFrom_factor (nat_power_absorbs h).some).embedding
  exact ⟨_, ha.comp hf⟩

private theorem card_prod_le_right (hc : lift.{v} (card I) ≤ lift.{u} (card J)) :
    lift.{v} (card (I × J)) ≤ lift.{max u v} (card J) := by
  rw [lift_id'.{v, u}, lift_umax.{v, u}, card, mk_prod]
  have hω : ℵ₀ ≤ lift.{u} (card J) := aleph0_le_lift.mpr (aleph0_le_card J)
  exact max_le hω ((mul_le_mul' ((lift_le.mpr (mk_le_card I)).trans hc)
    (lift_le.mpr (mk_le_card J))).trans_eq (mul_eq_self hω))

/-- Embedding criterion for a product of nonzero Banach spaces. -/
theorem embeds_pi_power_iff [∀ i, Nontrivial (X i)] (hj : ¬ FiniteDimensional ℝ (J → F)) :
    (∃ f : (∀ i, X i) → J → F, IsEmbedding f) ↔
      lift.{v} (card I) ≤ lift.{u} (card J) ∧
      ∀ i, lift.{v} (density (X i)) ≤ lift.{w} (card J) ∨
        lift.{z} (density (X i)) ≤ lift.{w} (density F) := by
  classical
  constructor
  · rintro ⟨f, hf⟩
    refine ⟨lift_card_le_of_injective_pi (x := 0) hf.continuous.continuousAt hf.injective,
      fun i ↦ ?_⟩
    have he : LeftInverse (Function.eval i) (Function.update (0 : ∀ i, X i) i) :=
      fun _ ↦ Function.update_self _ _ _
    have h := lift_density_le_of_embedding_power (hf.comp
      (he.isEmbedding (continuous_apply i) (continuous_const.update i continuous_id)))
    rwa [weight_eq_density] at h
  rintro ⟨hc, hd⟩
  choose g hg using fun i ↦ embeds_power_of_density hj (hd i)
  obtain ⟨e, he⟩ := embed_small_power hj (card_prod_le_right hc)
  exact ⟨_, he.comp (Homeomorph.piCurry.symm.isEmbedding.comp (IsEmbedding.piMap hg))⟩

end TopologyByExample.Banach
