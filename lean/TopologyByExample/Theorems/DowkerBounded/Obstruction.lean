/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DowkerBounded.Thinning
public import TopologyByExample.Theorems.DowkerBounded.Joining
public import TopologyByExample.Theorems.DowkerBounded.Boxes

/-!
# The common-minimum obstruction for deleting traces

If an unbounded family of failures has fixed profile data, then at some single
minimum the translated closed windows cover the circle. The lower function determining
the shifts is taken from the unbounded test set itself.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order

namespace TopologyByExample.DowkerBounded

open OpenProblems.Solutions.MooreLSpace

/-- The trace selected by the rotation at its first coordinate. -/
def selected (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω) (z : Ω → UnitAddCircle)
    (I : Ω → Set UnitAddCircle) (b : Ω) : Set Ω :=
  {a | ⊥ < a ∧ a < b ∧ osc e L a b • z (first (L a b)) ∈ I (first (L a b))}

/-- Deletion of the traces at `F` covers the whole prescribed tail. -/
def Covered (A : Ω → Set Ω) (U : Set Ω) (b q : Ω) (F : Finset Ω) : Prop :=
  ∀ a ∈ U, q < a → a ∈ A b → ∃ t ∈ F, a ∈ A t

variable {e : Ω → Ω → ℕ} {L : Ω → Ω → Finset Ω} {I : Ω → Set UnitAddCircle}
    {z : Ω → UnitAddCircle} {U B : Set Ω} {r q : Ω} {P : Finset Profile}

theorem Bounds.profile_lt {b : Ω} {F : Finset Ω} (h : Bounds e L b r q F)
    (hL : LowerTraceAxioms L) (hp : profiles e L r b F = P) {p : Profile} (hm : p ∈ P) :
    first p.1 < r := by
  obtain ⟨t, ht, rfl⟩ := mem_profiles.mp (hp.symm ▸ hm)
  have hne := h.later _ ht
  exact hne.2.1 _ (first_mem (hL.nonempty b t h.limit.bot_lt hne.1))

/-- Failure forces the absence of a gap for a tuple of shifts determined by one lower point. -/
theorem obstruction (he : CoherentFTO e) (hL : LowerTraceAxioms L)
    (hz : LinearIndependent ℤ z) (ho : ∀ x, IsOpen (I x)) (hn : ∀ x, (I x).Nonempty)
    (hu : ¬BddAbove U) (hb : ¬BddAbove B)
    (h : ∀ b ∈ B, ∃ F : Finset Ω, Bounds e L b r q F ∧ profiles e L r b F = P ∧
        Covered (selected e L z I) U b q F) :
    ∃ a ∈ U, q < a ∧ ∃ x > r, ∃ c, ¬Room I z P (shift (e a) x c) := by
  obtain ⟨C, hc, hv⟩ := club_runs he hL hu hb
  obtain ⟨d, hd, hq⟩ := (hc.inter_Ioi q).isStationary cof_ne |>.nonempty
  obtain ⟨hl, ⟨R⟩, hp⟩ := hv d hd
  obtain ⟨F₀, hF₀, hP₀, _⟩ := h (R.b 0) (R.good 0).2.2.1
  have hdx : r < R.x := hF₀.high d hq (R.above hL 0) _ (R.x_mem 0)
  let c := e (R.b 0) R.x
  refine ⟨R.a 0 0, (R.good 0).1, lt_of_lt_of_le hq ((R.good 0).2.1 0),
    R.x, hdx, c, fun hr ↦ ?_⟩
  obtain ⟨N, hN⟩ := simultaneous_phases hz (ho R.x) (hn R.x)
    (fun _ hm ↦ (hF₀.profile_lt hL hP₀ hm).trans hdx) hr
  obtain ⟨a, ha, hqa, had, hf, n, hosc⟩ := R.realize he hL hl hp hq N
  obtain ⟨m, hm, hpos, hneg⟩ := hN n
  obtain ⟨F, hF, hP, hcov⟩ := h _ (R.good m).2.2.1
  have h0 := bot_le.trans_lt hqa
  have hab := had.trans (R.above hL m)
  obtain ⟨hx, hnum⟩ := hosc m hm
  obtain ⟨t, ht, _, _, hh⟩ := hcov a ha hqa ⟨h0, hab, by rw [hx, hnum]; exact hpos⟩
  obtain ⟨hlt, hlow⟩ := hF.later t ht
  obtain ⟨hy, heq⟩ := prepend hL h0 hab hlt hlow (hF.high a hqa hab)
    hx hf (R.upper_fixed m)
  have hmem : profile e L r (R.b m) t ∈ P := hP ▸ mem_profiles.mpr ⟨t, ht, rfl⟩
  rw [hy, heq, hnum] at hh
  exact hneg _ hmem hh

end TopologyByExample.DowkerBounded
