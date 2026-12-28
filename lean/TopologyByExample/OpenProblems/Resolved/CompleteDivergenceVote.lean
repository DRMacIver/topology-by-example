/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceBits
import TopologyByExample.Forcing.Constructible.Condensation

/-!
# Recursive exit evaluations from lists of tests

For the list version of A. Dow's *Compact C-closed spaces need not be sequential*,
we compute the mismatch of an exit from a branch at one level using only earlier
mismatches. The one-step rule has a bounded definition in the language of sets.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Vote

open TopologyByExample.Forcing TransitiveModel Iteration

/-- Ordinal exits can be tested above their own height. Nonordinal tags
denote natural rows, which can be tested at every height. -/
def Active (i j : ZFSet.{u}) : Prop := i ∈ j ∨ ¬ZFSet.IsOrdinal i

/-- Each code at height j specifies a level or singleton and a bit.
Q specifies the acceptable bits. -/
def Fires (A i j Y n : ZFSet.{u}) (Q : ZFSet.{u} → Prop) : Prop :=
  ∃ x z, ZFSet.pair x z ∈ A ∧ x = ZFSet.pair j n ∧
    ∃ l u, z = ZFSet.pair l u ∧ (i = l ∨ l ∈ j ∧ Active i l ∧ l ∈ Y) ∧ Q u

/-- At the first matching entry of this list the bit differs from that of r.
The empty set codes false. -/
def Opposite (A i j Y r s : ZFSet.{u}) :=
  ∃ k n, ZFSet.pair k n ∈ s ∧ Fires A i j Y n (fun u ↦ u = ∅ ↔ j ∈ r) ∧
    ∀ l m, ZFSet.pair l m ∈ s → l ∈ k → ¬ Fires A i j Y m (fun _ ↦ True)

/-- The block of the first split for the current prefix. -/
def Origin (σ G r j a : ZFSet.{u}) :=
  Match σ G r j a ∧ ∀ x ∈ a, ¬Match σ G r j x

/-- The exit fails at its own level. At higher levels the first matching
test must be read at the earliest slot for this prefix. -/
def step (σ L e A G r i : ZFSet.{u}) : Bits.Rule.{u} := fun j Y ↦
  i = j ∨ Active i j ∧ ∃ z β, ZFSet.pair z β ∈ L ∧
    ∃ a l, z = ZFSet.pair a l ∧ l = j ∧ Origin σ G r j a ∧
      ∃ s ∈ ran e, Split.Occurs e β G.toSet s ∧ Opposite A i j Y r s

variable {A i j Y Z n r s σ L e G : ZFSet.{u}}

private theorem fires_congr (h : ∀ l ∈ j, l ∈ Y ↔ l ∈ Z) {Q : ZFSet.{u} → Prop} :
    Fires A i j Y n Q ↔ Fires A i j Z n Q := by
  unfold Fires
  refine exists_congr fun x ↦ exists_congr fun z ↦ and_congr_right fun _ ↦
    and_congr_right fun _ ↦ exists_congr fun l ↦ exists_congr fun u ↦
      and_congr_right fun _ ↦ and_congr (or_congr Iff.rfl (and_congr_right fun hl ↦
        and_congr Iff.rfl (h l hl))) Iff.rfl

/-- An exit evaluation needs only the earlier bits. -/
theorem earlier : Bits.Earlier (step σ L e A G r i) := by
  intro j Y Z h
  unfold step
  refine or_congr Iff.rfl (and_congr_right fun _ ↦ exists_congr fun z ↦ exists_congr fun β ↦
    and_congr_right fun _ ↦ exists_congr fun a ↦ exists_congr fun l ↦
      and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun s ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_)
  unfold Opposite
  exact exists_congr fun k ↦ exists_congr fun n ↦ and_congr_right fun _ ↦
    and_congr (fires_congr h) (forall_congr' fun l ↦ forall_congr' fun m ↦
      imp_congr_right fun _ ↦ imp_congr_right fun _ ↦ not_congr (fires_congr h))

private theorem delta_active (i j : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ Active (ρ i) (ρ j) :=
  (PureDelta0.mem i j).or (PureDelta0.isOrdinal i).not

private theorem delta_fires (a i j y n : ℕ) {Q : (ℕ → ZFSet.{u}) → ZFSet.{u} → Prop}
    (h : PureDelta0 fun ρ ↦ Q (fun k ↦ ρ (k + 4)) (ρ 0)) :
    PureDelta0 fun ρ ↦ Fires (ρ a) (ρ i) (ρ j) (ρ y) (ρ n) (Q ρ) := by
  exact PureDelta0.bex_pair_mem a ((PureDelta0.isPair (j+2) (n+2) 1).and
    (PureDelta0.bex_pair 0 (((PureDelta0.eq (i+4) 1).or ((PureDelta0.mem 1 (j+4)).and
      ((delta_active (i+4) 1).and (PureDelta0.mem 1 (y+4))))).and h)))

/-- The first match in a finite list can be tested by bounded quantifiers. -/
theorem delta_opposite (a i j y r s : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ Opposite (ρ a) (ρ i) (ρ j) (ρ y) (ρ r) (ρ s) := by
  have h := delta_fires (a+2) (i+2) (j+2) (y+2) 0
    (Q := fun ρ u ↦ u = ∅ ↔ ρ (j+2) ∈ ρ (r+2))
    ((PureDelta0.isEmpty.{u} 0).iff (PureDelta0.mem (j+6) (r+6)))
  have ht := delta_fires (a+4) (i+4) (j+4) (y+4) 0
    (Q := fun _ _ ↦ True) ((PureDelta0.eq.{u} 0 0).of_iff fun _ ↦ iff_true_intro rfl)
  exact PureDelta0.bex_pair_mem s (h.and
    (PureDelta0.ball_pair_mem (s+2) ((PureDelta0.mem 1 3).imp ht.not)))

/-- The complete recursion step is bounded, including the lookup of the
earliest matching split and the search through the generic filter. -/
theorem delta_step (σ l e a g r i j y : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      step (ρ σ) (ρ l) (ρ e) (ρ a) (ρ g) (ρ r) (ρ i) (ρ j) (ρ y) := by
  have ho := (delta_match.{u} (σ+4) (g+4) (r+4) (j+4) 1).and
    (PureDelta0.ball 1 (delta_match (σ+5) (g+5) (r+5) (j+5) 0).not)
  have hs := PureDelta0.bex_ran (e+4) ((Split.delta_occurs.{u} (e+5) 3 (g+5) 0).and
    (delta_opposite (a+5) (i+5) (j+5) (y+5) (r+5) 0))
  exact (PureDelta0.eq i j).or ((delta_active i j).and
    (PureDelta0.bex_pair_mem l (PureDelta0.bex_pair 1
      ((PureDelta0.eq 0 (j+4)).and (ho.and hs)))))

end TopologyByExample.OpenProblems.Resolved.Dow.Vote
