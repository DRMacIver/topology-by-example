/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SpreadClosure.Assignment

/-!
# Countable compactness and closed colour classes

Every infinite set either has infinitely many points of one
colour or meets each colour in a finite set. Either way it
admits an allowed choice of witness. An infinite set of uncoloured
points admits witnesses of every colour.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SpreadClosure

open Cardinal hiding univ

namespace Ranked

/-- Distinct colours are disjoint. -/
theorem rows_disjoint : Pairwise fun i j ↦ Disjoint (row i) (row j) :=
  fun _ _ h ↦ disjoint_left.mpr fun _ hi hj ↦ h (Option.some.inj (hi.symm.trans hj))

/-- Closedness of a colour class in the new topology. -/
theorem row_closed (i : ℕ) : IsClosed (point '' row i) := by
  refine isOpen_compl_iff.mp fun x hx ↦ ?_
  have he : x ∉ row i := fun h ↦ hx (mem_image_of_mem _ h)
  by_cases h : ∃ a, assigned a = x
  · obtain ⟨a,rfl⟩ := h
    have hi : i ≠ a.val.2 := fun e ↦ he ((witness_colour a.val).trans (congrArg some e.symm))
    have hf : (range a.val.1 ∩ row i).Finite := a.property i hi
    have hm := converges (assigned a) (hf.isClosed.isOpen_compl.mem_nhds (fun h ↦ he h.2))
    refine mem_of_superset (inter_mem (support a) hm) ?_
    rintro y ⟨hy,hn⟩ ⟨z,hz,hzy⟩
    exact hn ⟨hy,point.injective hzy ▸ hz⟩
  exact mem_of_superset (singleton h) (singleton_subset_iff.mpr hx)

/-- A request supported by an infinite subset of S produces a witness in S's closure. -/
theorem acc_of_finite {S : Set Base} (hs : S.Infinite) (i : ℕ)
    (h : ∀ j, j ≠ i → (S ∩ row j).Finite) :
    ∃ x ∈ point '' row i, AccPt x (𝓟 (point '' S)) := by
  let s : ℕ ↪ Base := (hs.natEmbedding S).trans (Embedding.subtype fun x ↦ x ∈ S)
  have hm : range s ⊆ S := by
    rintro _ ⟨n,rfl⟩
    exact (hs.natEmbedding S n).property
  have ha : allowed (s,i) := fun j hj ↦ (h j hj).subset (inter_subset_inter_left _ hm)
  let a : {a // allowed a} := ⟨(s,i),ha⟩
  refine ⟨point (assigned a),mem_image_of_mem _ (witness_colour (s,i)),Ultra.accPt ?_⟩
  refine mem_of_superset (support a) ?_
  rintro _ ⟨n,rfl⟩
  exact ⟨hm (mem_range_self n),fun e ↦ (rank_lt a.val n).ne (congrArg rank e)⟩

/-- Every infinite set has an accumulation point in the refined topology. -/
theorem countablyCompact : CountablyCompactSpace Space := by
  have : T2Space Space := T2Space.of_injective_continuous point.symm.injective continuous_forget
  refine isCountablyCompact_univ_iff.mp
    (isCountablyCompact_iff_infinite_subset_has_accPt.mpr fun B _ hb ↦ ?_)
  let A := point ⁻¹' B
  have ha : A.Infinite := hb.preimage ((subset_univ B).trans point.surjective.range_eq.ge)
  have hs : ∃ S ⊆ A, S.Infinite ∧ ∃ i, ∀ j, j ≠ i → (S ∩ row j).Finite := by
    by_cases h : ∃ i, (A ∩ row i).Infinite
    · obtain ⟨i,hi⟩ := h
      refine ⟨_,inter_subset_left,hi,i,fun j hj ↦ finite_empty.subset ?_⟩
      exact fun _ hx ↦ (disjoint_left.mp (rows_disjoint hj) hx.2 hx.1.2).elim
    exact ⟨A,subset_rfl,ha,0,fun j _ ↦ not_infinite.mp (fun hj ↦ h ⟨j,hj⟩)⟩
  obtain ⟨S,hS,hi,i,h⟩ := hs
  obtain ⟨x,-,hx⟩ := acc_of_finite hi i h
  exact ⟨x,mem_univ _,hx.mono (principal_mono.mpr (image_subset_iff.mpr hS))⟩

end Ranked

end TopologyByExample.SpreadClosure
