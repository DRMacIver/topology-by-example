/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.FamilyEvents
public import TopologyByExample.Forcing.Capture.Signs.Small.Grading

/-!
# Uniform event codes for evaluations at a sign assignment

Use the same numerical language as for grading. For a given rational
bound and indices a single formula tests that bound on every pair
of arrays in every extension. The sign set need only be in the ground
model, with no restriction on its descriptive complexity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Program

open TransitiveModel PartitionForcing Capture.Trace Language Walsh
open CaptureIteration CaptureEvents

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {m : Language.{u}} [Numerical m]
  {D S A B t Z : ZFSet.{u}}

/-- Evaluation of a specified column of one row. -/
def score (v e t Z : ZFSet.{u}) (r n : ℕ) :=
  value (matrix (exam e t) r n) (signs Z v t)

/-- The same comparison in every transitive model, with a single ground token. -/
theorem score_test (hs : Stored V m.space m.tests) (r n : ℕ) (q : Fraction) :
    ∃ α : Requirement.{u}, ∃ k ∈ V, ∀ (W : Set ZFSet.{u}) [TransitiveModel W], ∀ v e t Z,
      α.test W v e k (ZFSet.pair t Z) ↔ score v e t Z r n ≤ fraction q := by
  have hv : m.Arith fun _ f i ↦ votes m f i = true := by
    simp_rw [votes_iff]
    aform
  have ha : m.Arith fun _ f (_ : ℕ) ↦
      value (matrix (m.realAt f 0) r n) (votes m f) ≤ fraction q :=
    Scalar.le (((Scalar.realAt m 0).matrix (Fn.const r) (Fn.const n)).eval
      (hv.pull Simple.id.snd)) (Scalar.of_fraction (Fn.const q))
  obtain ⟨R, hr, k, hk, he⟩ := uniform_arith hs lookup ha
  let α : Requirement.{u} := {
    test := fun _ _ v e k p ↦ R k (input e (unpack p).1 v (unpack p).1 (unpack p).2) ∅
    uniform := by
      unfold input
      uform [hr.use, left, right] }
  refine ⟨α, k, hk, fun W _ v e t Z ↦ ?_⟩
  have h := he _ (total m (input e t v t Z)) 0
  rw [exam_read, votes_input] at h
  simp only [α, unpack_pair, score]
  exact h

/-- Internal events for numerical comparisons throughout a family of orders. -/
theorem score_events (Q : ForcingFamily M.carrier D) (hd : D ∈ M.carrier)
    (hs : Stored M.carrier m.space m.tests) (hS : S ∈ M.carrier)
    (ha : A ∈ M.carrier) (hb : B ∈ M.carrier) (ht : t ∈ M.carrier) (hz : Z ∈ M.carrier)
    (r n : ℕ) (q : Fraction) :
    ∃ E : ZFSet.{u} → ZFSet.{u}, (∀ i ∈ M.carrier, E i ∈ M.carrier) ∧
      (Definable2 M.carrier fun F i ↦ F = E i) ∧
      ∀ i, ∀ hi : i ∈ D, CaptureEvents.Code (Q.poset i hi) {∅} (E i) ∧
        ∀ G, IsGeneric (Q.poset i hi) G → (Happens (E i) G ∅ ↔
          score (eval S (apply A i) G) (eval S (apply B i) G) t Z r n ≤ fraction q) := by
  obtain ⟨α, k, hk, he⟩ := score_test hs r n q
  have h : ForcingFamily.Parameters M.carrier S A B k (ZFSet.pair t Z) :=
    ⟨hS, ha, hb, hk, pair_mem ht hz⟩
  exact ⟨_, Q.event_mem α h, Q.event_def α h, fun _ hi ↦
    ⟨Q.event_code h hi α (trans hd hi), fun _ hg ↦
      (Q.event_iff h hi (trans hd hi) hg).trans (he _ _ _ _ _)⟩⟩

end TopologyByExample.Forcing.CaptureSmall.Program
