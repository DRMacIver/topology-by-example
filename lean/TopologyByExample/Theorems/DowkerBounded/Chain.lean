/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DowkerBounded.Words
public import TopologyByExample.Theorems.DowkerBounded.Club

/-!
# A Moore chain with fixed initial data

Instead of selecting a finite chain after choosing a length, select one infinite sequence
of steps. The minimum of the lower trace and the two functions up to that minimum stay fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order

namespace TopologyByExample.DowkerBounded

open OpenProblems.Solutions.MooreLSpace

variable {e : Ω → Ω → ℕ} {L : Ω → Ω → Finset Ω} {U B : Set Ω} {d : Ω}

/-- Encode an ordinal as the one coordinate of a tuple. -/
def singles (U : Set Ω) : Set (Fin 1 → Ω) := {a | a 0 ∈ U}

/-- One infinite run of Moore's alternating steps above the same limit. -/
structure Run (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω) (U B : Set Ω) (d : Ω) where
  /-- Lower ordinals recorded as singletons for the chain lemmas. -/
  a : ℕ → Fin 1 → Ω
  /-- Upper ordinals. -/
  b : ℕ → Ω
  /-- At the last trace point the lower function exceeds the upper. -/
  good : ∀ m, ChainGood e L (singles U) B d (a m) (b m)
  /-- Later stages preserve all earlier comparisons. -/
  rel : ∀ m n, m ≤ n → ChainRel e L d (a m) (b m) (a n) (b n)
  /-- Each step increases the count by one. -/
  count : ∀ m, oscList (e (a m 0)) (e (b m)) ((L d (b m)).sort (· ≤ ·)) =
    oscList (e (a 0 0)) (e (b 0)) ((L d (b 0)).sort (· ≤ ·)) + m

/-- Starting from a good pair, select one common run for all finite lengths. -/
theorem run_of_steps (hu : ¬BddAbove U) (hb : ¬BddAbove B)
    (heq : StepEq e L (singles U) B d) (hgt : StepGt e L (singles U) B d) :
    Nonempty (Run e L U B d) := by
  let S := {p : (Fin 1 → Ω) × Ω // ChainGood e L (singles U) B d p.1 p.2}
  have step (p : S) : ∃ q : S, ChainRel e L d p.val.1 p.val.2 q.val.1 q.val.2 ∧
      oscList (e (q.val.1 0)) (e q.val.2) ((L d q.val.2).sort (· ≤ ·)) =
      oscList (e (p.val.1 0)) (e p.val.2) ((L d p.val.2).sort (· ≤ ·)) + 1 := by
    obtain ⟨a, b, hg, hr, hc⟩ := chain_step e L _ _ heq hgt p.property
    exact ⟨⟨(a, b), hg⟩, hr, hc 0⟩
  choose f hf hg using step
  obtain ⟨x, hx, hdx⟩ := not_bddAbove_iff.mp hu d
  obtain ⟨y, hy, hdy⟩ := not_bddAbove_iff.mp hb d
  obtain ⟨a, b, h⟩ := chain_base e L _ _ hgt (a₀ := fun _ ↦ x) hx
    (fun _ ↦ hdx.le) hy hdy.le
  let s (m : ℕ) := f^[m] (⟨(a, b), h⟩ : S)
  have hs (m : ℕ) : s (m + 1) = f (s m) := Function.iterate_succ_apply' _ _ _
  refine ⟨fun m ↦ (s m).val.1, fun m ↦ (s m).val.2, fun m ↦ (s m).property, ?_, ?_⟩
  · intro m n hmn
    induction n, hmn using Nat.le_induction with
    | base => exact chainRel_refl e L d _ _
    | succ n _ ih =>
      rw [hs]
      exact ih.trans e L (hf _)
  intro m
  induction m with
  | zero => rfl
  | succ m ih =>
    rw [hs, hg, ih, Nat.add_assoc]

/-- On a club of limits Moore's steps and final choice work together. -/
theorem club_runs (he : CoherentFTO e) (hL : LowerTraceAxioms L)
    (hu : ¬BddAbove U) (hb : ¬BddAbove B) :
    ∃ C : Set Ω, IsClub C ∧ ∀ d ∈ C, IsSuccLimit d ∧ Nonempty (Run e L U B d) ∧
      PickBelow e (singles U) d := by
  obtain ⟨F, hf, h₁⟩ := exists_stepEq e L (singles U) B he hL
  obtain ⟨G, hg, h₂⟩ := exists_stepGt e L (singles U) B he hL
  obtain ⟨H, hh, h₃⟩ := exists_pickBelow e (singles U) he
  obtain ⟨C, hc, hs⟩ := closed_limits (F ⊔ G ⊔ H) fun i ↦
    ((hf i).union (hg i)).union (hh i)
  refine ⟨C, hc, fun d hd ↦ ?_⟩
  obtain ⟨hl, hv, hw⟩ := hs d hd
  obtain ⟨hfg, hH⟩ := closedUnder_union.mp hv
  obtain ⟨hF, hG⟩ := closedUnder_union.mp hfg
  refine ⟨hl, run_of_steps hu hb (h₁ d hl hF) (h₂ d hl hG ?_), h₃ d hH⟩
  intro x hx
  obtain ⟨c, hxc, hcd, hlc, hcl⟩ := hw x hx
  exact ⟨c, hxc, hcd, hlc, (closedUnder_union.mp (closedUnder_union.mp hcl).1).2⟩

namespace Run

variable (R : Run e L U B d)

theorem trace_nonempty (m : ℕ) : (L d (R.b m)).Nonempty := by
  obtain ⟨x, hx, _⟩ := (R.good m).2.2.2.2 0
  exact ⟨x, hx⟩

theorem above (hL : LowerTraceAxioms L) (m : ℕ) : d < R.b m := by
  refine ((R.good m).2.2.2.1).lt_of_ne ?_
  intro he
  have hh := R.trace_nonempty m
  rw [← he, hL.self] at hh
  exact Finset.not_nonempty_empty hh

/-- The common minimum of the traces. -/
def x : Ω := first (L d (R.b 0))

theorem first_eq (m : ℕ) : first (L d (R.b m)) = R.x :=
  first_endExtension (R.trace_nonempty 0) (R.rel 0 m (Nat.zero_le m)).1
    (R.rel 0 m (Nat.zero_le m)).2.1

theorem x_mem (m : ℕ) : R.x ∈ L d (R.b m) :=
  R.first_eq m ▸ first_mem (R.trace_nonempty m)

theorem lower_fixed (m : ℕ) (y : Ω) (hy : y ≤ R.x) : e (R.a m 0) y = e (R.a 0 0) y :=
  (R.rel 0 m (Nat.zero_le m)).2.2.1 0 y ⟨R.x, R.x_mem 0, hy⟩

theorem upper_fixed (m : ℕ) : e (R.b m) R.x = e (R.b 0) R.x :=
  (R.rel 0 m (Nat.zero_le m)).2.2.2.of_mem (R.x_mem 0)

end Run

end TopologyByExample.DowkerBounded
