/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.ReadPull

/-!
# Finite parameters witnessing failure of bounded coding

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Expr

variable {T : Type} [LinearOrder T] [WellFoundedLT T] {D : ℕ → Query}
    {R : Ground T} {M : Frame T} {q : Query} {b : T}

/-- If every finite extension of the cut is contained in a closed hull
coding no new bounded relation, then the cut is adequate. -/
theorem adequate_of_hulls (hd : Tests D) (hq : q.parts ⊆ range D)
    (h : ∀ p, Inside M.carrier p → ∃ H ⊆ M.carrier, Iic b ⊆ H ∧ Inside H p ∧
      ClosedFor M D H ∧ Earlier R (M.on H)) : Adequate R M D q b := by
  constructor
  · intro A v w p hv hp hw
    obtain ⟨H, hs, hb, hi, hc, he⟩ := h p hp
    have hr := ((hv.mono hb).append (ranges_constants A hi)).sub hw
    exact (he b hb q v w p hv hi hw).congr fun i ↦ (hc.stable hs hq _ (hr i)).symm
  · intro p hp a c A v w r hv hr hw
    obtain ⟨H, hs, hb, hi, hc, he⟩ := h (r ++ p) (inside_append.mpr ⟨hr, hp⟩)
    obtain ⟨hr', hp'⟩ := inside_append.mp hi
    have hu := ((hv.mono hb).append (ranges_constants A hr')).sub hw
    let z := v ++ constants A (r ++ p)
    have hpz : constants A p ⊆ z := by simp [z, constants]
    have hwz : w ⊆ z := by
      unfold z
      rw [constants, List.map_append]
      exact fun _ hx ↦ append_both (List.Subset.refl _) (List.subset_append_left _ _) (hw hx)
    have ht := c.read_params (D := D) (M := M.on H) a hpz hwz hp' hu
    exact (he.reads hb hv hi ht).congr fun i ↦ (c.restrict hc hd hs hp' (hu i)).symm

theorem finite_obstruction (hd : Tests D) (hq : q.parts ⊆ range D)
    (h : ¬Adequate R M D q b) :
    ∃ p, Inside M.carrier p ∧ ∀ H ⊆ M.carrier, Iic b ⊆ H → Inside H p →
      ClosedFor M D H → ¬Earlier R (M.on H) := by
  by_contra! hh
  exact h (adequate_of_hulls hd hq hh)

end TopologyByExample.Approachability
