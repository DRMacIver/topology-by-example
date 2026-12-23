/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.FanTrace
import Mathlib.Tactic.Linarith

/-!
# The forward recursion

At each step store the scalar residual and the projection from previous steps.
The scalar equation determines one new output. Updating the projection makes
the very same equations available in the opposite direction.

This file was written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section
open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.Carry

variable {δ : ℝ}

/-- A scalar residual together with the current projection. -/
abbrev State := ℝ × (ℝ → ℝ)

/-- Update the residual using the next input. -/
def nextVal (δ x : ℝ) (u : State) : ℝ := damp δ (u.2 u.1) + x

/-- The unique output fitting the backward equation. -/
def emit (δ : ℝ) (b : Weight) (i : ℕ) (x : ℝ) (u : State) : ℝ :=
  root (floorAt δ i) (scaleAt δ b i) (u.2 (nextVal δ x u)) u.1

/-- Starting with the identity projection, intersect with each new constraint. -/
def state (δ : ℝ) (b : Weight) (t : ℝ) (x : ℕ → ℝ) : ℕ → State
  | 0 => (t, id)
  | i+1 =>
    let u := state δ b t x i
    (nextVal δ (x i) u, fun z ↦ cap (floorAt δ i) (scaleAt δ b i)
      (emit δ b i (x i) u) (u.2 z))

/-- Emit the output one coordinate at a time. -/
def encode (δ : ℝ) (b : Weight) (t : ℝ) (x : ℕ → ℝ) (i : ℕ) : ℝ :=
  emit δ b i (x i) (state δ b t x i)

/-- First component of the forward state. -/
def residual (δ : ℝ) (b : Weight) (t : ℝ) (x : ℕ → ℝ) (i : ℕ) : ℝ :=
  (state δ b t x i).1

theorem state_snd (δ : ℝ) (b : Weight) (t : ℝ) (x : ℕ → ℝ) (i : ℕ) :
    (state δ b t x i).2 = window δ b (encode δ b t x) i := by
  induction i with
  | zero => rfl
  | succ i ih =>
    funext z
    change cap _ _ (encode δ b t x i) ((state δ b t x i).2 z) = _
    rw [ih]
    rfl

theorem encode_trace (hd : 0 < δ) (b : Weight) (t : ℝ) (x : ℕ → ℝ) :
    Trace δ b x (encode δ b t x) (residual δ b t x) := by
  constructor
  · intro i
    rw [← state_snd]
    rfl
  · intro i
    rw [← state_snd]
    exact root_eq (floor_nn hd i) (scale_pos hd b i)
      ((state δ b t x i).2 (residual δ b t x (i+1))) (residual δ b t x i)

theorem Trace.unique {b : Weight} {x y r : ℕ → ℝ} (h : Trace δ b x y r) (hd : 0 < δ) :
    encode δ b (r 0) x = y := by
  have out (i : ℕ) (u : State) (hr : u.1 = r i) (hp : u.2 = window δ b y i) :
      emit δ b i (x i) u = y i := by
    unfold emit nextVal
    rw [hr, hp, ← h.move i]
    exact root_unique (floor_nn hd i) (scale_pos hd b i) (h.split i)
  have st (i : ℕ) : (state δ b (r 0) x i).1 = r i ∧
      (state δ b (r 0) x i).2 = window δ b y i := by
    induction i with
    | zero => exact ⟨rfl, rfl⟩
    | succ i ih =>
      constructor
      · change nextVal δ (x i) (state δ b (r 0) x i) = _
        rw [nextVal, ih.1, ih.2, h.move i]
      · funext z
        change cap _ _ (emit δ b i (x i) (state δ b (r 0) x i))
          ((state δ b (r 0) x i).2 z) = _
        rw [out i _ ih.1 ih.2, ih.2]
        rfl
  funext i
  exact out i _ (st i).1 (st i).2

theorem continuous_encode (hd : 0 < δ) {Z : Type*} [TopologicalSpace Z]
    {b : Z → Weight} {t : Z → ℝ} {x : Z → ℕ → ℝ}
    (hb : Continuous b) (ht : Continuous t) (hx : Continuous x) :
    Continuous (fun z ↦ encode δ (b z) (t z) (x z)) := by
  let U (i : ℕ) (z : Z) := state δ (b z) (t z) (x z) i
  have step (i : ℕ) (hr : Continuous (fun z ↦ (U i z).1))
      (hp : ∀ v : Z → ℝ, Continuous v → Continuous (fun z ↦ (U i z).2 (v z))) :
      Continuous (fun z ↦ (U (i+1) z).1) ∧
      Continuous (fun z ↦ encode δ (b z) (t z) (x z) i) := by
    have hn : Continuous (fun z ↦ (U (i+1) z).1) :=
      ((continuous_damp δ).comp (hp _ hr)).add ((continuous_apply i).comp hx)
    exact ⟨hn, continuous_root continuous_const (continuous_scale hb i) (hp _ hn) hr
      (fun _ ↦ floor_nn hd i) (fun z ↦ scale_pos hd (b z) i)⟩
  have good (i : ℕ) : Continuous (fun z ↦ (U i z).1) ∧
      ∀ v : Z → ℝ, Continuous v → Continuous (fun z ↦ (U i z).2 (v z)) := by
    induction i with
    | zero => exact ⟨ht, fun _ hv ↦ hv⟩
    | succ i ih =>
      obtain ⟨hn, he⟩ := step i ih.1 ih.2
      exact ⟨hn, fun v hv ↦ continuous_cap continuous_const (continuous_scale hb i) he
        (ih.2 v hv) (fun _ ↦ floor_nn hd i) (fun z ↦ scale_pos hd (b z) i)⟩
  exact continuous_pi fun i ↦ (step i (good i).1 (good i).2).2

end TopologyByExample.OpenProblems.Solutions.Carry
