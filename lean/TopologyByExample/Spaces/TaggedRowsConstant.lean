/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TaggedRowsClip

/-!
# A simultaneous bound on all truncated values

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.TaggedRows

open RankedP ThinBranch
open scoped symmDiff

namespace Data

variable {I D : Type} [LinearOrder I] (A : Data I D)


theorem clip_agree_off {a b : I} (hab : a ≤ b) {K : Set (I ⊕ D)}
    (ho : ∀ t ∈ WithTop.some '' {i : I | Sum.inl i ∈ K},
      t ∉ Ico (a : WithTop I) (b : WithTop I)) (x : A.Space) :
    Agree (A.clip a x).val (A.clip b x).val K := by
  rintro (i | d) hi
  · change _ ∧ Sum.inl i ∈ mask D a ↔ _ ∧ Sum.inl i ∈ mask D b
    rw [mask_inl, mask_inl]
    refine and_congr_right fun _ ↦ ⟨fun h ↦ h.trans_le hab, fun h ↦ ?_⟩
    exact lt_of_not_ge fun h' ↦ ho _ (mem_image_of_mem _ hi)
      ⟨WithTop.coe_le_coe.mpr h', WithTop.coe_lt_coe.mpr h⟩
  exact iff_of_false (fun h ↦ mask_inr h.2) (fun h ↦ mask_inr h.2)

variable [Nonempty I] [WellFoundedLT I] {Y : Type} [TopologicalSpace Y]
  [FirstCountableTopology Y] [T1Space Y]

theorem constant (hl : OrdinalTail.Long I) {f : A.Space → Y} (hf : Continuous f) :
    ∃ b, ∀ c, b ≤ c → ∀ x, f (A.clip b x) = f (A.clip c x) := by
  by_contra! hn
  choose c hc x hx using hn
  obtain ⟨e, -, he⟩ := OrdinalTail.sequence hl.not_short c (fun _ ↦ Classical.arbitrary I)
  obtain ⟨d, hd⟩ := hl.bound (c ∘ e)
  obtain ⟨K, hk, ht⟩ := OrdinalTail.controls_on hf (A.lindelof_level d)
  obtain ⟨i, hi⟩ := OrdinalTail.miss_interval (a := e) (b := c ∘ e) he
    ((ordinary hk).image WithTop.some)
  have hm : A.clip (c (e i)) (x (e i)) ∈ A.level d :=
    span_mono (show A.starts (c (e i)) ⊆ A.starts d from by
      rintro _ ⟨r, b, hb, rfl⟩
      exact ⟨r, b, hb.trans (hd i).le, rfl⟩) (A.cut_mem _ _)
  exact hx _ (ht _ hm _ (A.clip_agree_off (hc _) hi _))

end Data

end TopologyByExample.TaggedRows
