/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointMatch

/-!
# A common test for a finite family of pieces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked

open RankedSupports Copies

/-- Pass the short pieces by rank and avoid the long ones by one test.
The cut depends only on the finite family, so the label may be chosen last. -/
theorem piece_tests {θ : OmegaOne} (hθ : ⊥ < θ) {H : Set Piece}
    (hf : H.Finite) (hg : ∀ P ∈ H, P.Good RankedIdeal.Valid) :
    ∃ r < θ, ∀ b : Index, rank b.val < θ →
      ∃ K : Set Label, K.Finite ∧ ∀ P ∈ H, ∀ d ∈ P.carrier, r ≤ rank d →
        EqOn (code d) (code b.val) K → d ∈ K := by
  let T : Set OmegaOne := insert ⊥ ((Piece.bound '' H) ∩ Iio θ)
  have ht : T.Finite := ((hf.image _).inter_of_left _).insert _
  obtain ⟨r, hr, hm⟩ := Set.exists_max_image T id ht (insert_nonempty _ _)
  have hl : r < θ := hr.elim (fun h ↦ h ▸ hθ) (fun h ↦ h.2)
  refine ⟨r, hl, fun b hb ↦ ?_⟩
  have hs (P : Piece) (hp : P ∈ H) :
      ∃ K : Set Label, K.Finite ∧ ∀ d ∈ P.carrier, r ≤ rank d →
        EqOn (code d) (code b.val) K → d ∈ K := by
    rcases lt_or_ge P.bound θ with he | he
    · refine ⟨∅, finite_empty, fun d hd hl ↦ ?_⟩
      have hle : P.bound ≤ r := hm P.bound (Or.inr ⟨mem_image_of_mem _ hp, he⟩)
      exact (not_lt_of_ge (hle.trans hl) ((hg _ hp).1 _ hd)).elim
    obtain ⟨K, hk, hv⟩ := (hg _ hp).2 _ (hb.trans_le he) b.property
    exact ⟨K, hk, fun d hd _ ↦ hv d hd⟩
  choose! K hk hv using hs
  refine ⟨_, hf.biUnion hk, fun P hp d hd h he ↦ mem_iUnion₂.mpr ⟨P, hp, ?_⟩⟩
  exact hv P hp d hd h (he.mono (subset_biUnion_of_mem hp))

end Ranked

end TopologyByExample.IdealPoint
