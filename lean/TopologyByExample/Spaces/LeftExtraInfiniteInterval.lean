/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftExtraLocalFinite

/-!
# An infinite subset inside an ordinary interval

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.LeftDeletion.Line

variable {I : Rule} {A U : Set (Line I)} {x : Line I}

/-- In the absence of approach from the right, each neighbourhood
of the limit contains a basic ordinary interval meeting the set
in infinitely many points. -/
theorem many_in_interval {b : ℝ} (hb : x.val < b)
    (ha : ∀ y ∈ A, y.val < b → y.val < x.val) (hx : x ∈ closure A)
    {B : Set (Set ℝ)} (hc : B.Countable) (hB : IsTopologicalBasis B)
    (hu : U ∈ 𝓝 x) : ∃ V ∈ B, (A ∩ val ⁻¹' V).Infinite ∧ val ⁻¹' V ⊆ U := by
  obtain ⟨a, d, ⟨ha', hd⟩, F, hf, hs⟩ := around hu
  obtain ⟨c, hac, hcx⟩ := exists_between ha'
  let O := Ioo a x.val \ F
  have ho : IsOpen O := by
    rw [show O = Ioo a x.val \ insert x.val F by ext; simp [O]; grind]
    exact isOpen_Ioo.sdiff hf.closed
  have hsub : val ⁻¹' O ⊆ U :=
    fun _ h ↦ hs ⟨⟨h.1.1, h.1.2.trans hd⟩, h.2⟩
  let S := val '' A ∩ (Ico c x.val \ F)
  have he : S ⊆ O := fun _ h ↦ ⟨⟨hac.trans_le h.2.1.1, h.2.1.2⟩, h.2.2⟩
  by_contra hn
  have hm (V : Set ℝ) (hv : V ∈ B) (hv' : V ⊆ O) : (S ∩ V).Finite := by
    have h : (A ∩ val ⁻¹' V).Finite :=
      by_contra fun h' ↦ hn ⟨V, hv, h', (preimage_mono hv').trans hsub⟩
    refine (h.image val).subset ?_
    rintro _ ⟨⟨⟨y, hy, rfl⟩, _⟩, ht⟩
    exact ⟨y, ⟨hy, ht⟩, rfl⟩
  obtain ⟨hS, hS'⟩ := finite_traces ho he hc hB hm
  have hg := augment hf hac (S := S) (fun _ h ↦ h.2.1) hS hS'
  obtain ⟨y, ⟨hy, hy'⟩, hyA⟩ := mem_closure_iff.mp hx _ (basic isOpen_Ioo hg)
    (show x ∈ val ⁻¹' (Ioo c b \ (F ∪ S)) from ⟨⟨hcx, hb⟩, hg.avoids⟩)
  exact hy' (Or.inr ⟨mem_image_of_mem _ hyA, ⟨hy.1.le, ha y hyA hy.2⟩,
    fun h ↦ hy' (Or.inl h)⟩)

end TopologyByExample.LeftDeletion.Line
