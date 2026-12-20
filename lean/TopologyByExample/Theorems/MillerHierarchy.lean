/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import TopologyByExample.Theorems.MillerComponents
public import TopologyByExample.Theorems.MillerSharp

/-!
# A ring of sets with strictly increasing finite levels and countably closed union

Apply the ordinal sum criterion to the algebras of tests at all positive
depths. The exact finite ranks show strict growth at every finite step.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
Extended by Codex (GPT-6, OpenAI's AI model) under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.Miller

/-- The sum of the algebras of modified leaf tests at all positive depths. -/
def exampleRing : Set (Set (Σ _ : ℕ, Tree)) :=
  ordinalSum (X := fun _ : ℕ ↦ Tree) (fun n ↦ R (n + 1))

private theorem ends (i : ℕ) : ContainsEnds (R (i + 1)) := (algebra_R _).containsEnds

/-- Both extreme cuts are present in the initial family. -/
theorem exampleRing_containsEnds : ContainsEnds exampleRing :=
  ordinalSum_containsEnds (X := fun _ : ℕ ↦ Tree) ends

/-- The entire first component belongs to the ring, but its complement is not even layered. -/
theorem exampleRing_not_compl : ∃ A ∈ exampleRing, Aᶜ ∉ finiteLevels exampleRing := by
  let Y := fun _ : ℕ ↦ Tree
  let A := pad (X := Y) 0 univ
  have ha : A ∈ exampleRing := pad_mem (X := Y) ends 0 (ends 0).univ
  refine ⟨A, ha, ?_⟩
  intro hc
  rw [exampleRing, finiteLevels_ordinalSum (X := Y) ends] at hc
  let t : Tree := (false, 0)
  have hp : (⟨1, t⟩ : Σ i, Y i) ∈ Aᶜ := by simp [A, pad]
  have hn := hc.1 (show (0 : ℕ) < 1 by decide) hp t
  exact hn (Or.inr ⟨t, mem_univ _, rfl⟩)

/-- The generated family consists of all layered sets whose slices have the Baire property. -/
theorem exampleRing_finiteLevels :
    finiteLevels exampleRing =
      ordinalSum (X := fun _ : ℕ ↦ Tree) (fun _ ↦ {s | BaireMeasurableSet s}) := by
  rw [exampleRing, finiteLevels_ordinalSum (X := fun _ : ℕ ↦ Tree) ends]
  exact congrArg ordinalSum (funext fun n ↦ finiteLevels_R (n + 1))

/-- Every adjacent pair of finite stages differs. -/
theorem exampleRing_strict (n : ℕ) : alt exampleRing n ⊂ alt exampleRing (n + 1) := by
  apply lt_of_le_of_ne (alt_mono exampleRing (Nat.le_succ n))
  intro he
  let Y := fun _ : ℕ ↦ Tree
  rw [exampleRing, alt_ordinalSum (X := Y) ends, alt_ordinalSum (X := Y) ends] at he
  have hs := (ordinalSum_eq_iff (X := Y) (fun i ↦ (ends i).alt n)
    (fun i ↦ (ends i).alt (n + 1))).mp he
  cases n with
  | zero => exact first_step (hs 0)
  | succ n =>
    have ht := (hs n).trans ((alternating_exact n (n + 2)).mpr le_rfl)
    exact (Nat.not_succ_le_self (n + 1)) ((alternating_exact n (n + 1)).mp ht)

/-- A negative answer to Miller's finite stabilization question for rings of sets. -/
theorem exampleRing_counterexample : Counterexample exampleRing := by
  constructor
  · exact fun _ ha _ hb ↦ ordinalSum_union (X := fun _ : ℕ ↦ Tree)
      (R := fun n ↦ R (n + 1)) (fun _ _ hi _ hj ↦ (algebra_R _).union hi hj) ha hb
  · exact fun _ ha _ hb ↦ ordinalSum_inter (X := fun _ : ℕ ↦ Tree)
      (R := fun n ↦ R (n + 1)) (fun _ _ hi _ hj ↦ (algebra_R _).inter hi hj) ha hb
  · apply (countablyClosed_finiteLevels_ordinalSum_iff (X := fun _ : ℕ ↦ Tree) ends).mpr
    intro i
    rw [finiteLevels_R]
    exact countablyClosed_baire
  · intro n hn
    apply (exampleRing_strict n).2
    conv_rhs => rw [← hn]
    exact subset_iUnion (alt exampleRing) (n + 1)

end TopologyByExample.Miller
