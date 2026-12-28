/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailContinuum

/-!
# Principal equivalences for the ordinal-tail family

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

open Cardinals CoverGames

variable {I : Type} [LinearOrder I] [WellFoundedLT I] [Uncountable I]

theorem Short.clopen (h : Short I) : IsClopen (range (incl I)) := by
  have := h.lindelof
  refine ⟨PSpace.isClosed_of_isLindelof (isLindelof_range (continuous_incl I)), ?_⟩
  let f (x : Space I) := incl I x * last I
  have hc : Continuous f := (continuous_incl I).mul continuous_const
  have he : (range (incl I))ᶜ = range f := by
    ext y
    constructor
    · intro hy
      obtain ⟨x, hx | hx⟩ := cosets y
      · exact (hy ⟨x, hx⟩).elim
      exact ⟨x, hx⟩
    rintro ⟨x, rfl⟩ ⟨w, hw⟩
    apply last_outside (I := I)
    refine ⟨x⁻¹ * w, ?_⟩
    rw [map_mul, map_inv, hw]
    exact inv_mul_cancel_left _ _
  exact isClosed_compl_iff.mp (he ▸ PSpace.isClosed_of_isLindelof (isLindelof_range hc))

theorem ambient_profile (I : Type) [LinearOrder I] [WellFoundedLT I] [Uncountable I] :
    LindelofSpace (Ambient I) ∧ IsEmbedding (incl I) ∧ last I ∉ range (incl I) ∧
      (∀ y : Ambient I, ∃ x : Space I, incl I x = y ∨ incl I x * last I = y) ∧
      (Short I → IsClopen (range (incl I))) ∧ (¬ Short I → DenseRange (incl I)) :=
  ⟨ambient_lindelof I, embedding I, last_outside, cosets, Short.clopen, dense_incl⟩

theorem countable_images (I : Type) [LinearOrder I] [WellFoundedLT I] [Uncountable I] :
    (∀ K : Set (WithTop I), K.Countable → Countable (Pattern K)) ∧
    NarrowP.IsNarrow (Space I) := ⟨fun _ ↦ countable_pattern, narrow I⟩

theorem dimensions (I : Type) [LinearOrder I] [WellFoundedLT I] [Uncountable I] :
    #(Space I) = #I ∧ networkWeight (Space I) = #I ∧
    density (Space I) = #I ∧ spread (Space I) = #I :=
  ⟨size I, network I, density_eq I, spread_eq I⟩

theorem changes (I : Type) [LinearOrder I] [WellFoundedLT I] :
    Continuous (jumpMap (I := I)) ∧ Function.Surjective (jumpMap (I := I)) ∧
      ∀ x y : Space I, (jumpMap (x * y)).val = (jumpMap x).val ∆ (jumpMap y).val :=
  ⟨continuous_jumpMap, jumpMap_onto, jumpMap_mul⟩

theorem cover_profile (I : Type) [LinearOrder I] [WellFoundedLT I] [Uncountable I] :
    (VanDouwenDSpace (Space I) ↔ ¬ Long I) ∧
      (UltraparacompactSpace (Space I) ↔ ¬ Long I) ∧
      (RealcompactSpace (Space I) ↔ ¬ Long I) :=
  ⟨d_iff, ⟨fun h hl ↦ hl.not_ultra h, ultra⟩, realcompact_iff⟩

omit [Uncountable I] in
theorem strategy (h : Short I) : ∀ k : Kind, Wins k .one .history (Space I) := h.strategy

theorem slim_normal (h : Slim I) (hl : Long I) : NormalSpace (Space I) :=
  h.normal hl

theorem double_non_normal (h : Double I) (hl : Long I) : ¬ NormalSpace (Space I) :=
  h.not_normal hl

theorem weight_profile (I : Type) [LinearOrder I] [WellFoundedLT I] [Uncountable I] :
    weight (Space I) = width I ∧ piWeight (Space I) = width I ∧
      character (Space I) = width I ∧ piCharacter (Space I) = width I ∧
      (#I = ℵ₁ → width I = #I) ∧ (#I = Order.succ ℵ₁ → width I = #I) :=
  ⟨(weights I).1, (weights I).2, (characters I).2, (characters I).1,
    fun h ↦ (width_first h).trans h.symm, fun h ↦ (second_width h).trans h.symm⟩

theorem tightness_profile (I : Type) [LinearOrder I] [WellFoundedLT I] [Uncountable I] :
    (tightness (Space I) = ℵ₁ ↔ Slim I) ∧
      (#I = Order.succ ℵ₁ → ¬ Slim I → tightness (Space I) = Order.succ ℵ₁) :=
  ⟨tightness_first, tightness_second⟩

theorem extent_profile (I : Type) [LinearOrder I] [WellFoundedLT I] [Uncountable I] :
    ((∀ S : Set (Space I), ¬S.Countable → ∃ x, AccPt x (𝓟 S)) ↔ Short I ∨ Long I) ∧
      (Pseudo (Space I) ↔ Short I ∨ Long I) ∧ (Middle I →
        ∃ D : Set (Space I), IsClosed D ∧ IsDiscrete D ∧ #D = ℵ₁) := by
  refine ⟨extent_iff, pseudo_iff, fun h ↦ ?_⟩
  obtain ⟨e⟩ := alternating h.1 h.2
  exact e.closed_discrete

omit [WellFoundedLT I] [Uncountable I] in
theorem continuous_clip (b : I) : Continuous (clip b) := by
  apply continuous_def.mpr
  intro U hu
  refine RankedP.isOpen_iff.mpr fun x hx ↦ ?_
  obtain ⟨K, hk, hs⟩ := RankedP.isOpen_iff.mp hu (clip b x) hx
  refine ⟨above b '' K, hk.image _, fun y hy ↦ hs ?_⟩
  exact fun i hi ↦ hy (above b i) (mem_image_of_mem _ hi)

omit [WellFoundedLT I] [Uncountable I] in
theorem level_settled {b : I} {x : Space I} (h : x ∈ level b) : Settled x.val b := by
  obtain ⟨L, he⟩ := h
  rw [← he]
  clear he
  induction L with
  | nil => exact fun _ _ ↦ Iff.rfl
  | cons t L ih =>
    obtain ⟨a, ha, h⟩ := t.mem
    intro i hi
    rw [ThinBranch.add, ← h, mem_symmDiff, mem_symmDiff, ih i hi]
    have hm : (i : WithTop I) ∈ tail a := mem_tail.mpr (ha.trans hi)
    simp only [hm, top_mem_tail]

theorem levels (b : I) :
    IsLindelof (level b) ∧ (∀ x : Space I, ∃ a, Settled x.val a) ∧
      Continuous (clip b) ∧ (∀ x, clip b x ∈ level b) ∧ (∀ x ∈ level b, clip b x = x) :=
  ⟨level_lindelof b, settled, continuous_clip b, clip_mem_level b,
    fun _ h ↦ clip_eq (level_settled h)⟩

theorem real_profile (I : Type) [LinearOrder I] [WellFoundedLT I] [Uncountable I] :
    (RFactorizableGroup (Space I) ↔ Short I ∨ Long I) ∧
      (RFactorizableGroup (Space I) ↔ Pseudo (Space I)) :=
  ⟨factor_iff, factor_iff_pseudo⟩

theorem extension_profile (I : Type) [LinearOrder I] [WellFoundedLT I] [Uncountable I] :
    (Extends I ℝ ↔ Short I ∨ Long I) ∧
      (Short I ∨ Long I → ∀ (Y : Type) [TopologicalSpace Y] [FirstCountableTopology Y]
        [T1Space Y], Extends I Y) :=
  ⟨extends_iff, fun h _ _ _ _ ↦ extend_functions h⟩

theorem game_profile (I : Type) [LinearOrder I] [WellFoundedLT I] [Uncountable I] :
    (Wins .point .fin .history (Space I) ↔ Short I) ∧
      (Short I → ∀ k : Kind, Wins k .one .history (Space I)) :=
  ⟨strategic_iff, strategy⟩

instance : Uncountable (PLotsSpace.OmegaTwo ⊕ₗ PLotsSpace.OmegaTwo) :=
  aleph0_lt_mk_iff.mp ((aleph0_lt_aleph_one.trans first_lt_second).trans_eq double_size.symm)

instance : Uncountable (PLotsSpace.OmegaTwo ⊕ₗ OmegaOne) :=
  aleph0_lt_mk_iff.mp ((aleph0_lt_aleph_one.trans first_lt_second).trans_eq middle_size.symm)

theorem second_normal :
    NormalSpace (Space PLotsSpace.OmegaTwo) ∧
      ¬NormalSpace (Space (PLotsSpace.OmegaTwo ⊕ₗ PLotsSpace.OmegaTwo)) :=
  ⟨slim_second.normal long_second, (double_sum _).not_normal long_sum⟩

end TopologyByExample.OrdinalTail
