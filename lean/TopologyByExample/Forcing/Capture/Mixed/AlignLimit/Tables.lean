/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.AlignLimit.Images
public import TopologyByExample.Forcing.Capture.Mixed.Climb.Series
public import TopologyByExample.Forcing.Capture.Mixed.Climb.Table

/-!
# Recording the alignment choices in the smaller universe

Along a ladder the stage records are given by an internal sequence.
The choices depend only on the current record, the limit order and
the partial lifts from the first model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureAlignLimit

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

open CaptureStages CaptureIteration ProperIteration CapturePairing CaptureAlignment CaptureFlow

variable {Λ : Layout M} {κ : ZFSet.{u}}

/-- The test on a cut, with all its order data explicit. -/
def Permitted (B L C E K h x p : ZFSet.{u}) :=
  CaptureMarks.Predense B L K p ∧
    (∀ y ∈ K, y ∈ B → ∀ v ∈ B, ZFSet.pair v p ∈ L → ZFSet.pair v y ∈ L →
      ZFSet.pair v (apply h y) ∈ L) ∧
    CaptureNoNew.Reduction B L C E p x ∧ CaptureNoNew.Reduction B L C E p (apply h x)

/-- The test records precisely the alignment event and the two projections. -/
theorem permitted_iff :
    Permitted P.P P.le Q.P Q.le K h x p ↔ p ∈ piece P Q K h x := by
  rw [Permitted, CaptureMarks.predense_iff, mem_piece, mem_aligned, mem_shadow, mem_shadow]
  exact ⟨fun ⟨hg, hh, h₁, h₂⟩ ↦ ⟨⟨hg, fun y hy hp v hv ↦ hh y hy hp v hv.mem_left hv⟩,
    ⟨hg.1, h₁⟩, hg.1, h₂⟩, fun ⟨⟨hg, hh⟩, ⟨_, h₁⟩, _, h₂⟩ ↦
    ⟨hg, fun y hy hp v _ ↦ hh y hy hp v, h₁, h₂⟩⟩

/-- The cut can be looked up in the internal sequence. -/
theorem definable_choice (Q : ForcingPoset V) (hf : F ∈ V) (hk : K ∈ V) (hh : h ∈ V) :
    Definable3 V (fun n x p ↦ Read V (apply F n) fun B L _ ↦
      Permitted B L Q.P Q.le K h x p) := by
  have hp := Q.P_mem
  have hl := Q.le_mem
  unfold Read triple Permitted CaptureNoNew.Reduction CaptureNoNew.Compatible
    CaptureMarks.Predense
  zfdef [apply_def (V := V), apply_internal]

variable {s₀ : Setup Λ X}

namespace Site

variable (s : Site s₀)

/-- An internal sequence of records for the cuts. -/
theorem records : Series s.world.carrier fun n ↦ record (s.old n) := by
  have he (n) := (Λ.previous_value (Λ.empty s.here) (s.ladder.mem n)).trans
    (Λ.old_live s.here (s.common n).mem (s.inside n)).code
  have hs : Series s.world.carrier s.η :=
    s.ladder.series.transfer (subset_genericExtension _ s.here.one_mem)
  have ht := hs.lookup ((Λ.previous_name s.hσ).value s.here)
  simp only [he] at ht
  exact ht

/-- The underlying sets of the cuts also form an internal sequence. -/
theorem orders : Series s.world.carrier fun n ↦ (s.old n).P := by
  obtain ⟨F, hf, -, -, he⟩ := s.records.graph
  have hd : Definable2 s.world.carrier fun n x ↦
      Read s.world.carrier (apply F n) fun B _ _ ↦ x = B := by
    unfold Read triple
    zfdef [apply_def (V := s.world.carrier), apply_internal]
  refine series_of_def hd (fun n ↦ (s.old n).P_mem) fun n x _ ↦ ?_
  rw [he, read_record]

/-- The choice events along the ladder form an internal relation. -/
theorem stored_choices :
    Stored s.world.carrier fun n x p ↦ x ∈ s.U ∧ p ∈ s.choices n x := by
  obtain ⟨F, hf, -, -, he⟩ := s.records.graph
  refine store_triples s.seen s.ambient.P_mem (fun n _ _ h ↦ ⟨h.1,
      (s.cut n).sub (mem_aligned.mp (mem_piece.mp h.2).1).1.1⟩)
    (definable_choice s.ambient hf s.internal_model s.internal_map) fun n x hx p _ ↦ ?_
  rw [he, read_record, permitted_iff, and_iff_right hx]

/-- A permissible next move below the current label. -/
abbrev moves (n : ℕ) := Move s.ambient (s.D n)

/-- All permissible moves along the ladder are recorded in the same universe. -/
theorem stored_moves :
    Stored s.world.carrier fun n x y ↦ x ∈ s.U ∧ y ∈ s.U ∧ s.moves n x y := by
  obtain ⟨F, hf, -, -, he⟩ := s.series.graph
  have hd : Definable3 s.world.carrier fun n x y ↦ Move s.ambient (apply F n) x y := by
    unfold Move
    zfdef [apply_def (V := s.world.carrier), apply_internal, definable_le s.ambient]
  refine store_triples s.seen s.seen (fun _ _ _ h ↦ ⟨h.1, h.2.1⟩) hd fun n x hx y hy ↦ ?_
  rw [he, and_iff_right hx, and_iff_right hy]

end Site

end TopologyByExample.Forcing.CaptureAlignLimit
