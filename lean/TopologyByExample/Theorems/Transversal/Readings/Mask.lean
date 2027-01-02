/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Readings.Levels

/-!
# Finite intersections and their probabilities

The tests only need to check one label at a time. An auxiliary finite
list records points where the label has been excluded.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter MeasureTheory
open scoped ENNReal

namespace TopologyByExample.Alpha.Transversal.Readings

open Forcing PartitionTight FairBits OldReals

variable {D : Set (Set ℕ)} {ι : Type} [Primcodable ι] {U : Label → Set Stream}

theorem Coded.measurable {E : ι → Set Stream} (h : Coded D E) (i : ι) :
    MeasurableSet (E i) := by
  obtain ⟨l, hl⟩ := h.level i
  have he : E i = {y | fill (seg y l) ∈ E i} := by
    ext z
    exact hl _ _ (by simpa only [length_seg] using (seg_fill (seg z l)).symm)
  rw [he]
  exact measurableSet_seg l fun s ↦ fill s ∈ E i

/-- A set of events to avoid before accepting a label. -/
def mask (U : Label → Set Stream) (r : ℕ) (F : Set (ℕ × ℕ)) : Set Stream :=
  {z | ∀ d ∈ F, z ∉ U (r, d)}

theorem mask_measurable (hu : Coded D U) (r : ℕ) (F : Set (ℕ × ℕ)) :
    MeasurableSet (mask U r F) := by
  have he : mask U r F = ⋂ d ∈ F, (U (r, d))ᶜ := by ext; simp [mask]
  rw [he]
  exact MeasurableSet.biInter (to_countable _) fun _ _ ↦ (hu.measurable _).compl

/-- Conjoin an event with finitely many requirements on the same label. -/
theorem Coded.mask (hD : ArithClosed D) (hu : Coded D U)
    {r : ι → ℕ} {d : ι → ℕ × ℕ} (hr : Primrec r) (hd : Primrec d)
    {F : ι → Set (ℕ × ℕ)} (hf : ∀ i, (F i).Finite)
    (ha : Ar D fun p : ι × ℕ × ℕ ↦ p.2 ∈ F p.1) :
    Coded D fun i ↦ U (r i, d i) ∩ Readings.mask U (r i) (F i) := by
  constructor
  · obtain ⟨Q, hQ, he⟩ : ∃ Q : Label × Str → Prop, Ar D Q ∧ ∀ i s, fill s ∈ U i ↔ Q (i, s) :=
      ⟨_, hu.ar, fun _ _ ↦ Iff.rfl⟩
    obtain ⟨R, hR, he'⟩ : ∃ R : ι × ℕ × ℕ → Prop, Ar D R ∧ ∀ i a, a ∈ F i ↔ R (i, a) :=
      ⟨_, ha, fun _ _ ↦ Iff.rfl⟩
    simp only [mem_inter_iff, Readings.mask, mem_ofPred_eq, he, he']
    arith hD [hr, hd, hQ, hR]
  intro i
  choose l hl using hu.level
  obtain ⟨m, hm⟩ := (((hf i).insert (d i)).image fun a ↦ l (r i, a)).bddAbove
  refine ⟨m, fun y z h ↦ ?_⟩
  have he (a) (ha : a ∈ insert (d i) (F i)) :=
    hl (r i, a) y z (shorter (hm (mem_image_of_mem _ ha)) h)
  exact and_congr (he _ (mem_insert _ _)) (forall_congr' fun a ↦ forall_congr' fun ha ↦
    not_congr (he a (mem_insert_of_mem _ ha)))

/-- The label, the finite list, and a dyadic threshold. -/
abbrev Request := ℕ × List (ℕ × ℕ) × ℕ

/-- For this request the probability exceeds the threshold. -/
def heavy (U : Label → Set Stream) (a : Request) (d : ℕ × ℕ) : Prop :=
  ¬ bits (U (a.1, d) ∩ mask U a.1 {u | u ∈ a.2.1}) ≤ 2⁻¹ ^ a.2.2

theorem ar_heavy (hD : ArithClosed D) (hu : Coded D U) :
    Ar D fun p : Request × ℕ × ℕ ↦ heavy U p.1 p.2 := by
  let F (p : Request × ℕ × ℕ) := {u | u ∈ p.1.2.1}
  have hc := Coded.mask hD hu (r := fun p : Request × ℕ × ℕ ↦ p.1.1) (d := Prod.snd)
    (by arith hD) .snd (F := F) (fun p ↦ p.1.2.1.finite_toSet)
    (by simp only [F, mem_ofPred_eq]; arith hD)
  exact Ar.not hD ((hc.cost hD).comp hD (f := fun p : Request × ℕ × ℕ ↦
    (p, p.1.2.2)) (by arith hD))

end TopologyByExample.Alpha.Transversal.Readings
