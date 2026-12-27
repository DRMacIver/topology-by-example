/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointMarks
import all TopologyByExample.Spaces.RankedSupports

/-!
# Realising a row at a prescribed countable rank

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked

open RankedSupports Copies

/-- A single sparse set can be used as the children of an admitted
label of any specified rank at which the tests hold. -/
theorem admit_at {S : Set Label} {θ : OmegaOne} (hs : S.Countable)
    (hd : ∀ d ∈ S, rank d < θ ∧ RankedIdeal.Valid d)
    (hb : ∀ b : Index, rank b.val < θ → SparseAt S b.val) :
    ∃ a : Index, rank a.val = θ ∧ supp a.val = S := by
  obtain ⟨a, he, ha⟩ := realize S hs θ
  have hv : RankedIdeal.Valid a := by
    apply RankedIdeal.valid_single
    · rwa [ha, he]
    rw [ha, he]
    exact fun b h h' ↦ hb ⟨b, h'⟩ h
  exact ⟨⟨a, hv⟩, he, ha⟩

/-- At any rank above one, append finitely many marked labels
to a finite set of earlier children. -/
theorem finite_admit {S : Set Label} {θ : OmegaOne} (ht : succ ⊥ < θ)
    (n : ℕ) (hs : S.Finite) (hd : ∀ d ∈ S, rank d < θ ∧ RankedIdeal.Valid d) :
    ∃ a : Index, rank a.val = θ ∧ supp a.val = initial n ∪ S := by
  have hf := (initial_finite n).union hs
  refine admit_at hf.countable ?_ (fun _ _ ↦ ⟨_, hf, fun _ h _ ↦ h⟩)
  rintro d (⟨i, _, rfl⟩ | h)
  · exact ⟨ht, mark_valid RankedIdeal.rich i⟩
  exact hd _ h

/-- A countable set of indices which is sparse everywhere is small. -/
theorem small_of_sparse {A : Set Index} (ha : A.Countable)
    (h : ∀ b : Index, SparseAt (Subtype.val '' A) b.val) : family.Small A := by
  have hc := ha.image (Subtype.val : Index → Label)
  obtain ⟨r, hr⟩ := OmegaOne.bddAbove_of_countable (hc.image rank)
  have hd : ∀ d ∈ Subtype.val '' A, rank d < succ r ∧ RankedIdeal.Valid d := by
    rintro _ ⟨d, hd, rfl⟩
    exact ⟨(hr (mem_image_of_mem _ (mem_image_of_mem _ hd))).trans_lt (lt_succ _), d.property⟩
  obtain ⟨a, _, he⟩ := admit_at hc hd fun b _ ↦ h b
  exact ⟨a.val, a.property, fun d hd ↦ he.symm ▸ mem_image_of_mem _ hd⟩

end Ranked

end TopologyByExample.IdealPoint
