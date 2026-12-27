/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TaggedRowsExceptions
public import TopologyByExample.Spaces.TaggedRowsGroup
public import TopologyByExample.Spaces.LeptinPatterns

/-!
# A single countable test for every continuous real function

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


variable [Nonempty I] [WellFoundedLT I] {Y : Type} [TopologicalSpace Y]
  [FirstCountableTopology Y] [T1Space Y]

theorem except_test (hl : OrdinalTail.Long I) {f : A.Space → Y} (hf : Continuous f) :
    ∃ H : Set D, H.Countable ∧ ∃ K : Set (I ⊕ D), K.Countable ∧
      ∀ x y, Disjoint (A.tags x) H → Disjoint (A.tags y) H →
        Agree x.val y.val K → f x = f y := by
  obtain ⟨b, H, hh, he⟩ := A.exceptions hl hf
  obtain ⟨K, hk, h⟩ := OrdinalTail.controls_on hf (A.lindelof_level b)
  refine ⟨H, hh, K, hk, fun x y hx hy ht ↦ ?_⟩
  rw [he x hx, he y hy]
  exact h _ (A.clip_mem _ _) _ (A.clip_agree ht)

theorem tested (hl : OrdinalTail.Long I) {f : A.Space → Y} (hf : Continuous f) :
    ∃ K : Set (I ⊕ D), K.Countable ∧ ∀ x y, Agree x.val y.val K → f x = f y := by
  classical
  let z (T : Set D) := if h : T.Finite then (A.represents h).choose else (1 : A.Space)
  choose H hh K hk ht using fun T ↦ A.except_test hl
    (hf.comp (continuous_const.mul continuous_id : Continuous (fun x ↦ z T * x)))
  obtain ⟨S, hs, hr⟩ := Leptin.close (fun _ : Unit ↦ H) (fun _ ↦ hh)
  let M := {T : Set D | T.Finite ∧ T ⊆ S}
  let L := Sum.inr '' S ∪ ⋃ T ∈ M, K T
  refine ⟨L, (hs.image _).union ((countable_ofPred_finite_subset hs).biUnion fun t _ ↦ hk t),
    fun x y he ↦ ?_⟩
  let T := A.tags x ∩ S
  have hc : T.Finite := (A.tags_finite x).inter_of_left _
  have he' : T = A.tags y ∩ S := by
    ext d
    exact and_congr_left fun hd ↦ he _ (Or.inl (mem_image_of_mem _ hd))
  have hz : A.tags (z T) = T := by
    simp only [z, dite_eq_left hc, (A.represents hc).choose_spec]
  have good (w : A.Space) (hw : T = A.tags w ∩ S) :
      Disjoint (A.tags (z T * w)) (H T) := by
    rw [tags_mul, hz]
    refine Set.disjoint_left.mpr fun d hd hm ↦ ?_
    have hd' := hr () T hc inter_subset_right hm
    rw [mem_symmDiff, hw, mem_inter_iff] at hd
    tauto
  have agree : Agree (z T * x).val (z T * y).val (K T) := by
    intro i hi
    have hm : i ∈ L := Or.inr (mem_iUnion₂.mpr ⟨T, ⟨hc, inter_subset_right⟩, hi⟩)
    rw [mul, mul, mem_symmDiff, mem_symmDiff, he i hm]
  have h := ht T _ _ (good x rfl) (good y he') agree
  change f (z T * (z T * x)) = f (z T * (z T * y)) at h
  rwa [twice_mul, twice_mul] at h

end Data

end TopologyByExample.TaggedRows
