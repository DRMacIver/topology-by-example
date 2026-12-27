/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointRealize

/-!
# The first positive initial segment of a set of ranked labels

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked

open RankedSupports Copies

/-- Labels from a fixed set lying in a half-open interval of ranks. -/
def band (A : Set Index) (r θ : OmegaOne) : Set Index :=
  {d ∈ A | r ≤ rank d.val ∧ rank d.val < θ}

/-- A positive countable family has a nonempty initial segment
with every final band still positive. -/
theorem positive_band {A : Set Index} (ha : A.Countable) (hp : ¬family.Small A) :
    ∃ θ : OmegaOne, ⊥ < θ ∧ ∀ r < θ, ¬family.Small (band A r θ) := by
  let S (θ : OmegaOne) := {d ∈ A | rank d.val < θ}
  obtain ⟨t, ht⟩ := OmegaOne.bddAbove_of_countable (ha.image fun d ↦ rank d.val)
  have he : ¬family.Small (S (succ t)) := fun h ↦ hp (family.mono
    (B := S (succ t)) (fun _ hd ↦
      ⟨hd, (ht (mem_image_of_mem _ hd)).trans_lt (lt_succ _)⟩) h)
  obtain ⟨θ, hθ, hm⟩ := wellFounded_lt.has_min {θ | ¬family.Small (S θ)} ⟨_, he⟩
  refine ⟨θ, ?_, fun r hr h ↦ ?_⟩
  · by_contra! h
    apply hθ
    exact family.mono (fun _ hd ↦ (not_lt_of_ge (h.trans bot_le) hd.2).elim) family.empty
  have hl : family.Small (S r) := by_contra fun hn ↦ hm r hn hr
  apply hθ
  refine family.mono (fun d hd ↦ ?_) (family.union hl h)
  rcases lt_or_ge (rank d.val) r with h' | h'
  · exact Or.inl ⟨hd.1, h'⟩
  exact Or.inr ⟨hd.1, h', hd.2⟩

/-- A positive band fails a sparsity test at some label below its upper cut. -/
theorem nonsparse_band {A : Set Index} (ha : A.Countable) {r θ : OmegaOne}
    (hp : ¬family.Small (band A r θ)) :
    ∃ b : Index, rank b.val < θ ∧ ¬SparseAt (Subtype.val '' band A r θ) b.val := by
  by_contra! hn
  have hd : ∀ d ∈ Subtype.val '' band A r θ, rank d < θ ∧ RankedIdeal.Valid d := by
    rintro _ ⟨d, hd, rfl⟩
    exact ⟨hd.2.2, d.property⟩
  have hc : (band A r θ).Countable := ha.mono fun _ h ↦ h.1
  obtain ⟨a, _, he⟩ := admit_at (hc.image _) hd hn
  exact hp ⟨a.val, a.property, fun _ hd ↦ he.symm ▸ mem_image_of_mem _ hd⟩

end Ranked

end TopologyByExample.IdealPoint
