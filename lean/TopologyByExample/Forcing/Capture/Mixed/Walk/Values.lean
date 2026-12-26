/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Walk.Tables

/-!
# Values for the tower construction at a limit

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages
open NoNewReals (IsChain)

open CaptureNoNew

open CaptureFlow

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P Q R : ForcingPoset V} {Φ : Recipe.{u}} {G J H' : Set ZFSet.{u}}
  {A B C D E F H I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}
  {η ν ξ : ℕ → ZFSet.{u}} {m n : ℕ}
  {Λ : Layout M}

/-- Restrict a regular open value by a fixed assertion. -/
theorem value_if (hv : Value P A) (B : Prop) : Value P (ZFSet.sep (fun _ ↦ B) A) := by
  refine ⟨fun _ h ↦ hv.sub (ZFSet.mem_sep.mp h).1, fun _ _ hl h ↦ ?_, fun p hp ↦ ?_⟩
  · exact ZFSet.mem_sep.mpr ⟨hv.down hl (ZFSet.mem_sep.mp h).1, (ZFSet.mem_sep.mp h).2⟩
  obtain ⟨h, h'⟩ := mem_cover.mp hp
  obtain ⟨_, ha, -⟩ := h' _ h (.refl h)
  exact ZFSet.mem_sep.mpr ⟨hv.closed (cover_mono _ _ ZFSet.sep_subset hp), (ZFSet.mem_sep.mp ha).2⟩

namespace Walk

variable (w : Walk Λ X)

/-- A condition at this rung that is ready to continue, using the
smaller universe and a label from the order at the supremum. -/
def value (n : ℕ) (x : ZFSet.{u}) :=
  ZFSet.sep (fun _ ↦ x ∈ Λ.view w.here (w.s.ν n))
    (masters (w.near n) (w.localTail n) ∩ shadow (w.near n) w.P x)

/-- This test is regular open. -/
theorem regular (n : ℕ) (x : ZFSet.{u}) : Value (w.near n) (w.value n x) :=
  value_if ((masters_value _ _).inter ((w.near_cut n).principal x)) _

/-- The corresponding test in the final universe. -/
def ready (n : ℕ) (x p : ZFSet.{u}) :=
  x ∈ w.front n ∧ p ∈ masters (w.far n) (w.lifted (w.s.tail n)) ∧
    p ∈ shadow (w.far n) w.Q x

/-- The two tests are equivalent. -/
theorem ready_iff (hx : x ∈ w.P.P) : p ∈ w.value n x ↔ w.ready n x p := by
  have hv : x ∈ Λ.view w.here (w.s.ν n) ↔ x ∈ w.front n := by
    have hq := w.cut.sub hx
    exact ⟨fun h ↦ (ZFSet.mem_inter.mp
      ((w.visible (w.s.member n)).symm ▸ ZFSet.mem_inter.mpr ⟨hx, h⟩ :
        x ∈ w.seen (w.s.ν n))).2, fun h ↦
      (ZFSet.mem_inter.mp (w.visible (w.s.member n) ▸ (ZFSet.mem_inter.mpr ⟨hq, h⟩ :
        x ∈ w.seen (w.s.ν n)) : x ∈ w.P.P ∩ Λ.view w.here (w.s.ν n))).2⟩
  unfold value ready
  rw [ZFSet.mem_sep, ZFSet.mem_inter, hv, and_comm, ← w.same_master, w.same,
    ((w.near_cut n).later w.sub).shadow_later w.cut hx]
  rfl

/-- One internal table describes all the choices at all the cuts. -/
theorem choices : Stored w.world.carrier fun n x p ↦ x ∈ w.P.P ∧ p ∈ w.value n x := by
  obtain ⟨O, ho, -, -, he⟩ := w.orders.graph
  obtain ⟨A, ha, -, -, ha'⟩ := w.tails.graph
  obtain ⟨B, hb, -, -, hb'⟩ := w.heads.graph
  let test (k x p : ZFSet.{u}) := Read w.world.carrier (apply O k) fun C L _ ↦
    p ∈ C ∧ (∀ K ∈ apply A k, CaptureMarks.Predense C L K p) ∧
      (∀ r ∈ C, ZFSet.pair r p ∈ L → w.P.Compat r x) ∧ x ∈ apply B k
  have hd : Definable3 w.world.carrier test := by
    unfold test Read triple CaptureMarks.Predense
    zfdef [def_compat w.P, apply_def (V := w.world.carrier), apply_internal]
  refine store_triples w.P.P_mem w.P.P_mem (fun n x p h ↦
    ⟨h.1, (w.near_cut n).sub ((w.regular n x).sub h.2)⟩) hd fun n x hx p _ ↦ ?_
  unfold test value
  rw [he, read_record, ha', hb', and_iff_right hx, ZFSet.mem_sep, ZFSet.mem_inter, mem_masters,
    mem_shadow]
  simp only [CaptureMarks.predense_iff (P := w.near n), and_assoc]
  unfold Reduces
  exact and_congr_right fun hp ↦ and_congr_right fun _ ↦ (and_iff_right hp).symm

end Walk

end TopologyByExample.Forcing.CaptureMixed
