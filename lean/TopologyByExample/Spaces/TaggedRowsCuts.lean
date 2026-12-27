/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TaggedRowsBasic

/-!
# Countably many cuts on each row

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


omit [LinearOrder I] in
theorem ordinary {K : Set (I ⊕ D)} (hk : K.Countable) :
    {i : I | Sum.inl i ∈ K}.Countable :=
  hk.preimage Sum.inl_injective

theorem cut_agree {d : D} {a b : I} {K : Set (I ⊕ D)}
    (h : Agree (OrdinalTail.tail a) (OrdinalTail.tail b)
      (WithTop.some '' {i : I | Sum.inl i ∈ K})) : Agree (A.part d a) (A.part d b) K := by
  rintro (i | e) hi
  · have ht : a ≤ i ↔ b ≤ i :=
      OrdinalTail.mem_tail.symm.trans ((h _ (mem_image_of_mem _ hi)).trans OrdinalTail.mem_tail)
    rw [part_inl, part_inl, lt_iff_not_ge, lt_iff_not_ge, ht]
  exact iff_of_false (A.part_inr) (A.part_inr)

theorem cuts [WellFoundedLT I] (d : D) (K : I → Set (I ⊕ D))
    (hk : ∀ a, (K a).Countable) (b : I) :
    ∃ R : Set I, R.Countable ∧ R ⊆ Iic b ∧
      ∀ a ≤ b, ∃ i ∈ R, Agree (A.part d a) (A.part d i) (K i) := by
  obtain ⟨R, hr, hb, ht⟩ := OrdinalTail.hit
    (fun a ↦ WithTop.some '' {i : I | Sum.inl i ∈ K a})
    (fun a ↦ (ordinary (hk a)).image _) b
  refine ⟨R, hr, hb, fun a ha ↦ ?_⟩
  obtain ⟨i, hi, he⟩ := ht a ha
  exact ⟨i, hi, A.cut_agree he⟩

theorem match_cut {d e : D} {a b : I} {C : Set I} {K : Set (I ⊕ D)}
    (h : ∀ i ∈ C, i ∈ A.row d ↔ i ∈ A.row e ∧ i < b)
    (hk : {i : I | Sum.inl i ∈ K} ⊆ C) :
    Agree (A.part d a) (A.part e (min a b)) K := by
  rintro (i | t) hi
  · rw [part_inl, part_inl, h i (hk hi), lt_min_iff]
    tauto
  exact iff_of_false A.part_inr A.part_inr

end Data

end TopologyByExample.TaggedRows
