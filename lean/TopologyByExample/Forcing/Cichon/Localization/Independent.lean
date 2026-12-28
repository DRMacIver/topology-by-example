/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Diagram.Clopens
public import TopologyByExample.Forcing.Random.FairCoin

/-!
# Independent clopens for localization

The reverse Tukey comparison in Fremlin, Measure Theory, §522M uses
independent events. Regard a point of Cantor space as a sequence of
columns, each a fresh copy of Cantor space. Requiring the first n bits in
one column to vanish gives a clopen of mass two to the power minus n.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open MeasureTheory Set

namespace TopologyByExample.Forcing.Cichon.Localization

open Preparation Preparation.Random

/-- Split a coin-toss sequence into countably many disjoint columns. -/
def splitBits (w : Bits) (j n : ℕ) : Bool := w (Nat.pair j n)

private theorem split_measure (C : Set Bits) (hC : MeasurableSet C) (s : Finset ℕ) :
    μ.real {w | ∀ j ∈ s, splitBits w j ∈ C} = (μ.real C) ^ s.card := by
  let e := MeasurableEquiv.piCongrLeft (fun _ : ℕ ↦ Bool) Nat.pairEquiv
  let d := MeasurableEquiv.curry ℕ ℕ Bool
  have he : μ.map e.symm = Measure.infinitePi (fun _ : ℕ × ℕ ↦ fairCoin) := by
    rw [MeasurableEquiv.map_apply_eq_iff_map_symm_apply_eq]
    exact (Measure.infinitePi_map_piCongrLeft (fun _ : ℕ ↦ fairCoin) Nat.pairEquiv).symm
  have hd : μ.map (d ∘ e.symm) = Measure.infinitePi (fun _ : ℕ ↦ μ) := by
    rw [← Measure.map_map d.measurable e.symm.measurable, he]
    exact Measure.infinitePi_map_curry (fun (_ _ : ℕ) ↦ fairCoin)
  have hc := MeasurableSet.pi (Finset.countable_toSet s)
    (t := fun _ : ℕ ↦ C) (fun _ _ ↦ hC)
  have h : {w | ∀ j ∈ s, splitBits w j ∈ C} = (d ∘ e.symm) ⁻¹' Set.pi s (fun _ ↦ C) := by
    rfl
  rw [measureReal_def, h, ← Measure.map_apply (d.measurable.comp e.symm.measurable) hc, hd,
    Measure.infinitePi_pi _ fun _ _ ↦ hC, Finset.prod_const, ENNReal.toReal_pow]
  rfl

/-- Initial block of n zero bits. -/
def zeros (n : ℕ) : Set Bits :=
  {w | (fun i : Fin n ↦ w i) = (fun _ ↦ false)}

private theorem zeros_clopen (n : ℕ) : IsClopen (zeros n) :=
  (isClopen_discrete ({fun _ : Fin n ↦ false} : Set (Fin n → Bool))).preimage
    (f := fun (w : Bits) (i : Fin n) ↦ w i) (continuous_pi fun i ↦ continuous_apply i.val)

private theorem zeros_measure (n : ℕ) : μ.real (zeros n) = (2⁻¹ : ℝ) ^ n :=
  word_measure (fun _ : Fin n ↦ false)

/-- A specified column begins with n zeros. -/
def event (n j : ℕ) : Set Bits := {w | splitBits w j ∈ zeros n}

theorem event_clopen (n j : ℕ) : IsClopen (event n j) :=
  (zeros_clopen n).preimage (f := fun w ↦ splitBits w j)
    (continuous_pi fun i ↦ continuous_apply (Nat.pair j i))

theorem event_measure (n j : ℕ) : μ.real (event n j) = (2⁻¹ : ℝ) ^ n := by
  simpa [event, zeros_measure] using split_measure (zeros n)
    (zeros_clopen n).isOpen.measurableSet {j}

theorem miss_measure (n : ℕ) (s : Finset ℕ) :
    μ.real (⋂ j ∈ s, (event n j)ᶜ) = (1 - (2⁻¹ : ℝ) ^ n) ^ s.card := by
  have hc := (zeros_clopen n).isOpen.measurableSet
  have h : (⋂ j ∈ s, (event n j)ᶜ) = {w | ∀ j ∈ s, splitBits w j ∈ (zeros n)ᶜ} := by
    ext w
    exact mem_iInter₂
  rw [h, split_measure _ hc.compl, probReal_compl_eq_one_sub hc, zeros_measure]

/-- The independent event as an entry of a null code. -/
def eventCode (n j : ℕ) : ℕ :=
  (exists_piece n _ (event_clopen n j) (event_measure n j).le).choose

theorem region_eventCode (n j : ℕ) : region (piece n (eventCode n j)).val = event n j :=
  (exists_piece n _ (event_clopen n j) (event_measure n j).le).choose_spec

end TopologyByExample.Forcing.Cichon.Localization
