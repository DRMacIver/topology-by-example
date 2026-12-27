/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreLSpace.Oscillation

/-!
# Countable levels of the lower trace tree

The positive-coordinate part of the countable-level argument in
Proposition 7.13 of Moore's *A solution to the L space problem* follows
by induction on the height, using concatenation near limit ordinals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace Order

namespace TopologyByExample.CountableDeletion

namespace Moore

open OpenProblems.Solutions.MooreLSpace

variable {L : OmegaOne → OmegaOne → Finset OmegaOne}

/-- The lower traces above some earlier stage are recovered by
concatenation with the trace at the current stage. -/
private theorem exists_cutoff (hL : LowerTraceAxioms L) {θ β : OmegaOne}
    (hθ : ⊥ < θ) (hβ : θ ≤ β) :
    ∃ δ < θ, ∀ α, δ < α → α ≤ θ → L α β = L α θ ∪ L θ β := by
  suffices ∃ δ < θ, ∀ α, δ < α → α < θ → L α β = L α θ ∪ L θ β by
    obtain ⟨δ, hd, h⟩ := this
    refine ⟨δ, hd, fun α ha he ↦ ?_⟩
    rcases he.eq_or_lt with rfl | he
    · rw [hL.self, Finset.empty_union]
    exact h α ha he
  by_cases hl : IsSuccLimit θ
  · obtain ⟨γ, hg, hh⟩ := exists_gt_of_finite hl (L θ β).finite_toSet (hL.lt θ β hθ)
    obtain ⟨δ, hd, ha⟩ := hL.limit θ hl γ hg
    exact ⟨δ, hd, fun α hα h ↦ hL.concat _ _ _ h.le hβ fun x hx y hy ↦
      (hh x hx).trans (ha α hα h y hy)⟩
  have hn : ¬ IsSuccPrelimit θ := fun h ↦ hl ⟨not_isMin_of_lt hθ, h⟩
  rw [isSuccPrelimit_iff_forall_lt_nonempty_Ioo] at hn
  push Not at hn
  obtain ⟨δ, hd, h⟩ := hn
  exact ⟨δ, hd, fun α hα ha ↦
    (ne_empty_iff_nonempty.mpr (show (Ioo δ θ).Nonempty from ⟨α, hα, ha⟩) h).elim⟩

/-- The lower traces on positive ordinals through a countable stage. -/
noncomputable def traces (L : OmegaOne → OmegaOne → Finset OmegaOne)
    (θ β α : OmegaOne) : Finset OmegaOne :=
  if ⊥ < α ∧ α ≤ θ then L α β else ∅

/-- The tree of lower traces has countable levels. -/
theorem countable_traces (hL : LowerTraceAxioms L) (θ : OmegaOne) :
    (range (traces L θ)).Countable := by
  induction θ using WellFoundedLT.induction with
  | _ θ ih =>
    by_cases hθ : ⊥ < θ
    · let extend (δ : OmegaOne) (p : (OmegaOne → Finset OmegaOne) × Finset OmegaOne)
          (α : OmegaOne) :=
        if α ≤ δ then p.1 α else if α ≤ θ then L α θ ∪ p.2 else ∅
      refine (((OmegaOne.countable_Iio θ).image (traces L θ)).union
        ((OmegaOne.countable_Iio θ).biUnion fun δ hd ↦
          ((ih δ hd).prod (countable_finset_lt θ)).image (extend δ))).mono ?_
      rintro _ ⟨β, rfl⟩
      rcases lt_or_ge β θ with hb | hb
      · exact Or.inl ⟨β, hb, rfl⟩
      obtain ⟨δ, hd, h⟩ := exists_cutoff hL hθ hb
      refine Or.inr (mem_biUnion (x := δ) hd
        ⟨(traces L δ β, L θ β), ⟨mem_range_self β, hL.lt _ _ hθ⟩, ?_⟩)
      funext α
      by_cases ha : α ≤ δ
      · simp [extend, traces, ha, ha.trans hd.le]
      have hα : δ < α := not_le.mp ha
      by_cases he : α ≤ θ
      · simp [extend, traces, ha, he, bot_le.trans_lt hα, h α hα he]
      simp [extend, traces, ha, he]
    apply (countable_singleton (fun _ : OmegaOne ↦ (∅ : Finset OmegaOne))).mono
    rintro _ ⟨β, rfl⟩
    apply funext
    intro α
    exact ite_eq_right fun h ↦ hθ (h.1.trans_le h.2)

end Moore

end TopologyByExample.CountableDeletion
