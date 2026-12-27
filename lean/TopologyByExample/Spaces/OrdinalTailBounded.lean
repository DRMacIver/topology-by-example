/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailClip

/-!
# Lindelöfness of bounded tails and the groups they generate

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

variable {I : Type} [LinearOrder I]

theorem missed {a b : I} (hab : a ≤ b) {K : Set (WithTop I)}
    (h : ¬Agree (tail a) (tail b) K) :
    ∃ i : I, (i : WithTop I) ∈ K ∧ i < b ∧ a ≤ i := by
  by_contra! hn
  apply h
  intro t ht
  cases t with
  | top => exact iff_of_true (top_mem_tail _) (top_mem_tail _)
  | coe i =>
    rw [mem_tail, mem_tail]
    exact ⟨fun hi ↦ le_of_not_gt fun hb ↦ (hn i ht hb).not_ge hi, hab.trans⟩

variable [WellFoundedLT I]

/-- Countably many prescribed tests suffice for all tails up to a fixed cut. -/
theorem hit (K : I → Set (WithTop I)) (hk : ∀ a, (K a).Countable) (b : I) :
    ∃ D : Set I, D.Countable ∧ D ⊆ Iic b ∧
      ∀ a ≤ b, ∃ i ∈ D, Agree (tail a) (tail i) (K i) := by
  induction b using WellFoundedLT.induction with
  | ind b ih =>
    let S := {i : I | (i : WithTop I) ∈ K b ∧ i < b}
    have hs : S.Countable :=
      ((hk b).preimage WithTop.coe_injective).mono fun _ h ↦ h.1
    choose D hd ht hu using fun i : S ↦ ih i.val i.property.2
    have := hs.to_subtype
    refine ⟨insert b (⋃ i, D i), (countable_iUnion hd).insert _, ?_, fun a hab ↦ ?_⟩
    · refine insert_subset (mem_Iic.mpr le_rfl) (iUnion_subset fun i ↦ ?_)
      exact (ht i).trans (Iic_subset_Iic.mpr i.property.2.le)
    by_cases h : Agree (tail a) (tail b) (K b)
    · exact ⟨b, Or.inl rfl, h⟩
    obtain ⟨i, hi, hb, ha⟩ := missed hab h
    obtain ⟨j, hj, he⟩ := hu ⟨i, hi, hb⟩ a ha
    exact ⟨j, Or.inr (mem_iUnion.mpr ⟨_, hj⟩), he⟩

theorem lindelof_starts (b : I) : LindelofSpace (Row (starts b)) := by
  apply isLindelof_univ_iff.mp
  apply isLindelof_of_countable_subcover
  intro ι U ho hc
  choose i hi using fun x ↦ mem_iUnion.mp (hc (mem_univ x))
  choose K hk ht using fun x ↦ RankedP.isOpen_iff.mp (ho _) _ (hi x)
  let f (a : I) : Row (starts b) := ⟨tail (min a b), ⟨_, min_le_right _ _, rfl⟩⟩
  obtain ⟨D, hd, he, hf⟩ := hit (K ∘ f) (fun a ↦ hk (f a)) b
  refine ⟨(i ∘ f) '' D, hd.image _, fun x _ ↦ ?_⟩
  obtain ⟨a, ha, heq⟩ := x.mem
  obtain ⟨j, hj, hu⟩ := hf a ha
  refine mem_iUnion₂.mpr ⟨_, mem_image_of_mem _ hj, ht (f j) ?_⟩
  change Agree x.val (tail (min j b)) (K (f j))
  rwa [← heq, min_eq_left (he hj)]

theorem lindelof_span (b : I) : LindelofSpace (Row (span (starts b))) := by
  have := lindelof_starts b
  exact span_lindelof

end TopologyByExample.OrdinalTail
