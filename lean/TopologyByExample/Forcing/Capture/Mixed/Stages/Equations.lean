/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Stages.Recursion
import TopologyByExample.Forcing.Boolean.Elementary.SkolemHull

/-!
# The equations at zero, successor and limit stages

These equations hold for the table itself, before passing to any
generic extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureStages

open TransitiveModel TreePoset CaptureFormula CaptureIteration
open Elementary (sUnion_insert_self)

open CaptureCanonical CaptureCuts CaptureThreads

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {Φ : Recipe.{u}} {G : Set ZFSet.{u}}
  {A B C D E F H I K L S T X Y Z a b c d e f i j k l m n p q r t u v w x y z α β γ δ : ZFSet.{u}}

/-- A selection from the rule when it reduces to a canonical name. -/
theorem selected {R : Requirement.{u}} (he : E ∈ V) (ht : T ∈ V) (hi : i ∈ V)
    (hb : b ∈ V) (hc : c ∈ V) (hd : d ∈ V)
    (h : ∀ a, Rule Φ V E T i (table Φ he ht i) a ↔
      Canonical R V P.P P.le P.one b c d a) :
    Canonical R V P.P P.le P.one b c d (atCut Φ he ht i) := by
  obtain ⟨a, ha, hv⟩ := exists_canonical R P.P_mem P.le_mem P.one_mem hb hc hd
  exact (h _).mp (apply_step Φ he ht hi ⟨a, ⟨ha, (h _).mpr hv⟩,
    fun _ hw ↦ CaptureCanonical.unique hw.1 ha ((h _).mp hw.2) hv⟩)

variable (Φ : Recipe.{u}) (he : E ∈ V) (ht : T ∈ V)

/-- At zero the name is the check name of the trivial order. -/
theorem zero : atCut Φ he ht ∅ = check ∅ (record (start V)) := by
  have h (a f) : Rule Φ V E T ∅ f a ↔ a = check ∅ (record (start V)) := by
    simp [Rule, Limit]
  have ha := check_mem (empty_mem V) (record_mem (start V))
  exact (h _ _).mp (apply_step Φ he ht (empty_mem V) ⟨_, ⟨ha, (h _ _).mpr rfl⟩,
    fun _ hw ↦ (h _ _).mp hw.2⟩)

/-- At a successor the name is taken over the preceding horizontal order. -/
theorem successor (hi : i ∈ V) (ho : i.IsOrdinal) (hp : apply E i = record P) :
    Canonical (next Φ) V P.P P.le P.one (atCut Φ he ht i) (check ∅ (apply T i))
      (check ∅ (insert i i)) (atCut Φ he ht (insert i i)) := by
  have hv := insert_mem hi hi
  refine selected he ht hv (atCut_mem Φ he ht hi)
    (check_mem (empty_mem _) (apply_mem ht hi)) (check_mem (empty_mem _) hv) fun a ↦ ?_
  have h₁ : insert i i ≠ (∅ : ZFSet) :=
    fun h ↦ ZFSet.notMem_empty _ (show i ∈ (∅ : ZFSet) from h ▸ ZFSet.mem_insert _ _)
  have h₂ : i ∈ insert i i := ZFSet.mem_insert _ _
  simp only [Rule, Limit, h₁, false_and, false_or, sUnion_insert_self ho, h₂, not_true_eq_false,
    and_false, or_false]
  constructor
  · rintro ⟨_, -, rfl, h⟩
    rw [hp, table_apply Φ he ht h₂, Pick, read_record] at h
    exact h
  intro h
  exact ⟨i, h₂, rfl, by rwa [hp, table_apply Φ he ht h₂, Pick, read_record]⟩

/-- At a nonzero limit take the canonical name for the limit construction. -/
theorem limit (hi : i ∈ V) (hl : Limit i) (hp : apply E i = record P) :
    Canonical finish V P.P P.le P.one (pack i (table Φ he ht i)) (check ∅ i)
      (check ∅ ∅) (atCut Φ he ht i) := by
  refine selected he ht hi (pack_mem hi (table_mem Φ he ht hi))
    (check_mem (empty_mem V) hi) (check_mem (empty_mem V) (empty_mem V)) fun a ↦ ?_
  have h₁ : i ≠ ∅ := by rintro rfl; exact ZFSet.notMem_empty _ hl.1
  simp only [Rule, h₁, false_and, false_or, hl, true_and, hp, Pick, read_record]
  refine or_iff_right ?_
  rintro ⟨_, hj, rfl, -⟩
  exact hl.2 hj

end TopologyByExample.Forcing.CaptureStages
