/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailIntervals

/-!
# Countable control from a common cut

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

variable {I : Type} [LinearOrder I] {Y : Type}

/-- A map determined by countably many answers. -/
def Tested (f : Space I → Y) : Prop :=
  ∃ K : Set (WithTop I), K.Countable ∧ ∀ x y, Agree x.val y.val K → f x = f y

theorem above_agree {K : Set (WithTop I)} {x y : Space I} {b : I}
    (h : Agree x.val y.val (above b '' K)) :
    Agree (clip b x).val (clip b y).val K :=
  fun _ ht ↦ h _ (mem_image_of_mem _ ht)

variable [Nonempty I] [WellFoundedLT I]

theorem tested (h : Short I ∨ Long I) [TopologicalSpace Y] [FirstCountableTopology Y]
    [T1Space Y] {f : Space I → Y} (hf : Continuous f) : Tested f := by
  rcases h with hs | hl
  · have := hs.lindelof
    obtain ⟨K, hk, he⟩ := controls_on hf isLindelof_univ
    exact ⟨K, hk, fun x y ↦ he y (mem_univ y) x⟩
  obtain ⟨b, hb⟩ := truncates hl hf
  obtain ⟨K, hk, he⟩ := controls_on hf (level_lindelof b)
  refine ⟨above b '' K, hk.image _, fun x y hxy ↦ ?_⟩
  exact (hb x).symm.trans ((he _ (clip_mem_level b y) _ (above_agree hxy)).trans (hb y))

theorem represented {K : Set (WithTop I)} (hk : K.Countable) :
    ∃ D : Set (Space I), IsLindelof D ∧ ∀ x : Space I, ∃ y ∈ D, Agree x.val y.val K := by
  by_cases h : Short I
  · have := h.lindelof
    exact ⟨_, isLindelof_univ, fun x ↦ ⟨_, mem_univ x, Agree.refl⟩⟩
  obtain ⟨b, hb⟩ := above_countable h (hk.preimage WithTop.coe_injective)
  refine ⟨level b, level_lindelof b, fun x ↦ ⟨_, clip_mem_level b x, fun i hi ↦ ?_⟩⟩
  change i ∈ x.val ↔ above b i ∈ x.val
  cases i with
  | top => rw [above_top]
  | coe i => rw [above, ite_eq_left (WithTop.coe_lt_coe.mpr (hb i hi))]

theorem representatives {K : Set (WithTop I)} (hk : K.Countable) :
    ∃ D : Set (Space I), D.Countable ∧ ∀ x : Space I, ∃ y ∈ D, Agree x.val y.val K := by
  obtain ⟨C, hc, hs⟩ := represented hk
  obtain ⟨D, hd, he⟩ := hc.elim_countable_subcover
    (fun x ↦ box x K) (fun x ↦ (box_clopen x hk).isOpen)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, mem_box⟩)
  refine ⟨D, hd, fun x ↦ ?_⟩
  obtain ⟨y, hy, hxy⟩ := hs x
  obtain ⟨z, hz, hyz⟩ := mem_iUnion₂.mp (he hy)
  exact ⟨z, hz, hxy.trans hyz⟩

end TopologyByExample.OrdinalTail
