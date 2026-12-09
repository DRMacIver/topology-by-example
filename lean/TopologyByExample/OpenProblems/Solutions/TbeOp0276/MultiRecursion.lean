/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

public import TopologyByExample.Theorems.LinkedFilterRecursion

/-!
# A continuum-length recursion for several filters at once

This generalises the library's continuum-length linked-family recursion
(`TopologyByExample.Theorems.LinkedFilterRecursion`) from one filter to a finite family of filters
`F : Fin n → Filter α` sharing one linked matrix and one pool of columns. A *requirement* is an
arbitrary datum; the programme supplies a monotone predicate saying when a family of filters has
handled a requirement, together with a step lemma: any family that is independent on a nonempty set
`K` of columns can be strengthened, coordinatewise, so as to handle a given requirement while
remaining independent on `K` minus finitely many columns. Each proper initial segment of the
recursion consumes fewer than continuum many columns, so the recursion runs through all continuum
many stages without any regularity assumption on the continuum.

The structure of the recursion, and the proofs, are adapted from the single-filter version in
`TopologyByExample.Theorems.LinkedFilterRecursion` (a file written by Codex, OpenAI's AI model,
under the direction of David R. MacIver) and follow it closely.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter Cardinal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0276

open TopologyByExample.LinkedFilters

/-- The data retained after one stage of the multi-filter recursion. -/
structure MultiStage (n : ℕ) (ι α : Type) where
  /-- The filters after resolving this stage's requirement. -/
  filter : Fin n → Filter α
  /-- The finitely many columns consumed at this stage. -/
  spent : Finset ι

/-- The matrix, initial filter, requirements and step lemma of a multi-filter recursion. -/
structure MultiProgramme (n : ℕ) (ι α R : Type) where
  /-- The linked matrix. -/
  matrix : ι → ι → ℕ → Set α
  /-- The starting filter of every coordinate. -/
  initial : Filter α
  /-- All columns are initially independent. -/
  independent : Independent matrix initial univ
  /-- There are continuum many available columns. -/
  cardinal : #ι = 𝔠
  /-- The requirement assigned to each stage. -/
  requirement : Stage → R
  /-- When a family of filters has handled a requirement. -/
  handled : R → (Fin n → Filter α) → Prop
  /-- Handling survives strengthening every coordinate. -/
  handled_mono : ∀ r F G, handled r F → (∀ k, G k ≤ F k) → handled r G
  /-- Each requirement can be handled at the cost of finitely many columns. -/
  step : ∀ (r : R) (F : Fin n → Filter α) (K : Set ι), (∀ k, Independent matrix (F k) K) →
    K.Nonempty → ∃ G : Fin n → Filter α, ∃ D : Finset ι, (∀ k, G k ≤ F k) ∧ (D : Set ι) ⊆ K ∧
      (∀ k, Independent matrix (G k) (K \ D)) ∧ handled r G

variable {n : ℕ} {ι α R : Type}

/-- The columns consumed strictly before the current stage. -/
def multiUsedBefore {a : Stage} (old : Iio a → MultiStage n ι α) : Set ι :=
  ⋃ b : Iio a, ((old b).spent : Set ι)

/-- Finitely many columns per earlier stage cannot exhaust continuum many columns. -/
theorem multi_available_nonempty (hι : #ι = 𝔠) {a : Stage} (old : Iio a → MultiStage n ι α) :
    (multiUsedBefore old)ᶜ.Nonempty := by
  have hb : #(multiUsedBefore old) ≤ #(Iio a) * ℵ₀ :=
    (mk_iUnion_le (fun b : Iio a ↦ ((old b).spent : Set ι))).trans
      (by gcongr; exact ciSup_le' fun _ ↦ mk_le_aleph0)
  have hsmall : #(multiUsedBefore old) < 𝔠 := hb.trans_lt
    (mul_lt_of_lt aleph0_le_continuum (BernsteinRecursion.cardinal_initial a)
      aleph0_lt_continuum)
  obtain ⟨x, _, hx⟩ := BernsteinRecursion.exists_outside
    (C := (univ : Set ι)) (by simpa using hι) hsmall
  exact ⟨x, hx⟩

/-- The invariants needed from an earlier history. -/
structure MultiGoodHistory (p : MultiProgramme n ι α R) {a : Stage}
    (old : Iio a → MultiStage n ι α) : Prop where
  /-- Every earlier filter extends the initial filter. -/
  extends_initial : ∀ b k, (old b).filter k ≤ p.initial
  /-- Later filters extend earlier filters. -/
  antitone : ∀ b c, b ≤ c → ∀ k, (old c).filter k ≤ (old b).filter k
  /-- Every earlier filter supports all columns still available now. -/
  independent : ∀ b k, Independent p.matrix ((old b).filter k) (multiUsedBefore old)ᶜ

/-- The filter generated, in one coordinate, by the initial filter and the earlier chain. -/
def multiPastFilter (p : MultiProgramme n ι α R) {a : Stage} (old : Iio a → MultiStage n ι α)
    (k : Fin n) : Filter α :=
  ⨅ b : Option (Iio a), b.elim p.initial (fun b ↦ (old b).filter k)

/-- In each coordinate the earlier filters and the initial filter form a directed family. -/
theorem MultiGoodHistory.directed {p : MultiProgramme n ι α R} {a : Stage}
    {old : Iio a → MultiStage n ι α} (h : MultiGoodHistory p old) (k : Fin n) :
    Directed (· ≥ ·) (fun b : Option (Iio a) ↦
      b.elim p.initial (fun b ↦ (old b).filter k)) := by
  intro b c
  cases b with
  | none =>
    cases c with
    | none => exact ⟨none, le_rfl, le_rfl⟩
    | some c => exact ⟨some c, h.extends_initial c k, le_rfl⟩
  | some b =>
    cases c with
    | none => exact ⟨some b, le_rfl, h.extends_initial b k⟩
    | some c =>
      rcases le_total b c with hbc | hcb
      · exact ⟨some c, h.antitone b c hbc k, le_rfl⟩
      · exact ⟨some b, le_rfl, h.antitone c b hcb k⟩

/-- The filters at the start of a stage support every unconsumed column. -/
theorem MultiGoodHistory.past_independent {p : MultiProgramme n ι α R} {a : Stage}
    {old : Iio a → MultiStage n ι α} (h : MultiGoodHistory p old) (k : Fin n) :
    Independent p.matrix (multiPastFilter p old k) (multiUsedBefore old)ᶜ := by
  apply Independent.iInf _ (h.directed k)
  intro b
  cases b with
  | none => exact p.independent.restrict (subset_univ _)
  | some b => exact h.independent b k

/-- The guarantees supplied by one completed stage. -/
structure MultiStepProperty (p : MultiProgramme n ι α R) (a : Stage)
    (old : Iio a → MultiStage n ι α) (d : MultiStage n ι α) : Prop where
  /-- The new filters extend the initial one. -/
  extends_initial : ∀ k, d.filter k ≤ p.initial
  /-- The new filters extend every earlier filter. -/
  extends_past : ∀ b k, d.filter k ≤ (old b).filter k
  /-- All remaining columns are independent. -/
  independent : ∀ k, Independent p.matrix (d.filter k) (multiUsedBefore old ∪ d.spent)ᶜ
  /-- The current requirement has been resolved. -/
  handled : p.handled (p.requirement a) d.filter

/-- A valid earlier history can always be extended through its next requirement. -/
theorem MultiProgramme.exists_step (p : MultiProgramme n ι α R) (a : Stage)
    (old : Iio a → MultiStage n ι α) (h : MultiGoodHistory p old) :
    ∃ d : MultiStage n ι α, MultiStepProperty p a old d := by
  obtain ⟨G, D, hGF, _, hG, hU⟩ := p.step (p.requirement a) (multiPastFilter p old)
    _ h.past_independent (multi_available_nonempty p.cardinal old)
  refine ⟨⟨G, D⟩, ⟨fun k ↦ (hGF k).trans (iInf_le _ none),
    fun b k ↦ (hGF k).trans (iInf_le _ (some b)), fun k ↦ ?_, hU⟩⟩
  simpa only [sdiff_eq, compl_union] using hG k

/-- One recursion step; the fallback is unused on the constructed valid history. -/
def MultiProgramme.stepData (p : MultiProgramme n ι α R) (a : Stage)
    (old : Iio a → MultiStage n ι α) : MultiStage n ι α := by
  classical
  exact if h : MultiGoodHistory p old then (p.exists_step a old h).choose
    else ⟨fun _ ↦ p.initial, ∅⟩

/-- A valid input history receives the promised extension. -/
theorem MultiProgramme.stepData_spec (p : MultiProgramme n ι α R) (a : Stage)
    (old : Iio a → MultiStage n ι α) (h : MultiGoodHistory p old) :
    MultiStepProperty p a old (p.stepData a old) := by
  simpa only [MultiProgramme.stepData, dite_eq_left h] using (p.exists_step a old h).choose_spec

/-- The actual continuum-length sequence of filter extensions. -/
def MultiProgramme.stages (p : MultiProgramme n ι α R) : Stage → MultiStage n ι α :=
  wellFounded_lt.fix fun a old ↦ p.stepData a (fun b : Iio a ↦ old b b.property)

/-- The recursion equation at one stage. -/
theorem MultiProgramme.stages_eq (p : MultiProgramme n ι α R) (a : Stage) :
    p.stages a = p.stepData a (fun b : Iio a ↦ p.stages b) := by
  rw [MultiProgramme.stages, WellFounded.fix_eq]

/-- Every stage satisfies its extension, independence and requirement invariants. -/
theorem MultiProgramme.stages_spec (p : MultiProgramme n ι α R) (a : Stage) :
    MultiStepProperty p a (fun b : Iio a ↦ p.stages b) (p.stages a) := by
  induction a using (wellFounded_lt : WellFounded ((· < ·) : Stage → Stage → Prop)).induction with
  | h a ih =>
    have hh : MultiGoodHistory p (fun b : Iio a ↦ p.stages b) := by
      constructor
      · intro b
        exact (ih b b.property).extends_initial
      · intro b c hbc k
        rcases lt_or_eq_of_le hbc with hbc | rfl
        · exact (ih c c.property).extends_past ⟨b, hbc⟩ k
        · exact le_rfl
      · intro b k
        apply ((ih b b.property).independent k).restrict
        intro x hx hbad
        rcases hbad with hbad | hbad
        · obtain ⟨c, hc⟩ := mem_iUnion.mp hbad
          have hca : (c.val : Stage) < a :=
            lt_trans (show (c.val : Stage) < b.val from c.property) b.property
          exact hx (mem_iUnion.mpr ⟨⟨c, hca⟩, hc⟩)
        · exact hx (mem_iUnion.mpr ⟨b, hbad⟩)
    rw [p.stages_eq a]
    exact p.stepData_spec a _ hh

/-- In each coordinate the filters form an antitone sequence. -/
theorem MultiProgramme.stages_antitone (p : MultiProgramme n ι α R) (k : Fin n) :
    Antitone (fun a ↦ (p.stages a).filter k) := by
  intro a b hab
  rcases lt_or_eq_of_le hab with hab | rfl
  · exact (p.stages_spec b).extends_past ⟨a, hab⟩ k
  · exact le_rfl

/-- The final filters are generated by all stages. -/
def MultiProgramme.result (p : MultiProgramme n ι α R) (k : Fin n) : Filter α :=
  ⨅ a, (p.stages a).filter k

/-- Each final filter is proper. -/
theorem MultiProgramme.result_neBot (p : MultiProgramme n ι α R) (k : Fin n) :
    NeBot (p.result k) := by
  apply iInf_neBot_of_directed' (p.stages_antitone k).directed_ge
  intro a
  exact ((p.stages_spec a).independent k).neBot

/-- Each final filter extends the initial filter. -/
theorem MultiProgramme.result_le_initial (p : MultiProgramme n ι α R) (k : Fin n) :
    p.result k ≤ p.initial :=
  (iInf_le _ (Classical.arbitrary Stage)).trans ((p.stages_spec _).extends_initial k)

/-- Every scheduled requirement is handled by the final filters. -/
theorem MultiProgramme.result_handles (p : MultiProgramme n ι α R) (a : Stage) :
    p.handled (p.requirement a) p.result :=
  p.handled_mono _ _ _ (p.stages_spec a).handled fun k ↦ iInf_le (fun a ↦ (p.stages a).filter k) a

end TopologyByExample.OpenProblems.Solutions.TbeOp0276
