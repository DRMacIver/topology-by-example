/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Climb.Both
public import TopologyByExample.Forcing.Capture.Mixed.Bounds.Products
public import TopologyByExample.Forcing.Capture.Mixed.TraceLimit.Limit

/-!
# Three readings of the forcing along a tower of models

We make the countable sequence of choices at the supremum of
the model cuts. The earlier induction hypotheses concern the
original universes at those cuts, while the final master assertion
is in the universe at the endpoint.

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
  {Φ : Recipe.{u}} {G J H' : Set ZFSet.{u}}
  {A B C D E F H I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}
  {η ν ξ : ℕ → ZFSet.{u}} {m n : ℕ}
  {Λ : Layout M}

/-- The earlier results used in the limit argument. -/
structure History (Λ : Layout M) (X : ZFSet.{u}) {i} (hi : i ∈ Λ.δ) : Prop where
  guide : Λ.Guided X
  transfer : Λ.Transfer X hi
  prior : ∀ j ∈ i, ∀ hj : j ∈ Λ.δ,
    Λ.Transfer X hj ∧ Λ.TowerLaw X hj ∧ Λ.Preserved hj

/-- A sequence of cuts together with its endpoint and generic. -/
structure Walk (Λ : Layout M) (X : ZFSet.{u}) where
  /-- The endpoint. -/
  i : ZFSet.{u}
  hi : i ∈ Λ.δ
  history : History Λ X hi
  /-- Horizontal filter at the endpoint. -/
  G : Set ZFSet.{u}
  hg : IsGeneric (Λ.hor hi) G
  /-- Size parameter for the models. -/
  θ : ZFSet.{u}
  /-- The tower. -/
  T : ZFSet.{u}
  /-- Starting cut. -/
  a : ZFSet.{u}
  /-- The sequence, chosen before passing to a forcing extension. -/
  s : Climb M.carrier θ T i a
  params : ∀ K ∈ T, X ⊆ K ∧ i ∈ K

namespace Walk

variable (w : Walk Λ X)

/-- The universe at the endpoint. -/
abbrev full := Λ.world w.hg

/-- Order at the endpoint. -/
abbrev Q := Λ.order w.hg

/-- The supremum of the cuts. -/
abbrev endCut := ceiling w.T w.i

/-- The supremum is itself an index. -/
theorem index : w.endCut ∈ Λ.δ :=
  w.s.ordinal.mem_of_subset_of_mem Λ.ord w.s.le w.hi

/-- The horizontal generic at the supremum. -/
theorem here : IsGeneric (Λ.hor w.index) (part (Λ.hor w.index) w.G) :=
  (Λ.cut w.index w.hi w.s.le).generic w.hg

/-- Universe in which we construct the thread. -/
abbrev world := Λ.world w.here

/-- Order in which we construct the thread. -/
abbrev P := Λ.order w.here

/-- The earlier universe is included in the later. -/
theorem sub : w.world.carrier ⊆ w.full.carrier :=
  (Λ.cut w.index w.hi w.s.le).extension _

/-- The earlier vertical order is a complete suborder of the last. -/
theorem cut : Cut (later w.P w.sub) w.Q := by
  have h := between (Λ.old_live w.hg w.index w.s.le) (Λ.live w.hg) w.index w.hi w.s.le
  rw [Λ.old_eq] at h
  exact h

/-- Each rung is a legitimate index. -/
theorem rung (n : ℕ) : w.s.η n ∈ Λ.δ :=
  Λ.ord.mem_trans (w.s.ladder.mem n) w.index

/-- Each rung strictly precedes the endpoint. -/
theorem earlier (n : ℕ) : w.s.η n ∈ w.i := w.s.le (w.s.ladder.mem n)

/-- Inclusion of a rung into the supremum. -/
theorem small (n : ℕ) : w.s.η n ⊆ w.endCut := w.s.ordinal.subset_of_mem (w.s.ladder.mem n)

/-- Inclusion of a rung into the endpoint. -/
theorem large (n : ℕ) : w.s.η n ⊆ w.i := w.s.ord.subset_of_mem (w.earlier n)

/-- Vertical forcing at a rung read at the supremum. -/
abbrev near (n : ℕ) := Λ.old w.here (w.rung n) (w.small n)

/-- Vertical forcing at a rung read at the endpoint. -/
abbrev far (n : ℕ) := Λ.old w.hg (w.rung n) (w.large n)

/-- The orders have not changed. -/
theorem same (n : ℕ) : w.far n = later (w.near n) w.sub :=
  old_before w.hg (w.rung n) w.index (w.small n) w.s.le (w.large n)

/-- Projection to the rung in the smaller universe. -/
theorem near_cut (n : ℕ) : Cut (w.near n) w.P :=
  between (Λ.old_live w.here (w.rung n) (w.small n)) (Λ.live w.here)
    (w.rung n) w.index (w.small n)

/-- Projection to the rung in the full universe. -/
theorem far_cut (n : ℕ) : Cut (w.far n) w.Q :=
  between (Λ.old_live w.hg (w.rung n) (w.large n)) (Λ.live w.hg)
    (w.rung n) w.hi (w.large n)

/-- The rungs increase. -/
theorem step (n : ℕ) : w.s.η n ⊆ w.s.η (n+1) :=
  (Λ.ord.mem (w.rung (n+1))).subset_of_mem (w.s.ladder.step n)

/-- The rungs form a chain of complete suborders. -/
theorem near_step (n : ℕ) : Cut (w.near n) (w.near (n+1)) :=
  between (Λ.old_live w.here (w.rung n) (w.small n))
    (Λ.old_live w.here (w.rung (n+1)) (w.small (n+1))) (w.rung n) (w.rung (n+1)) (w.step n)

/-- The same chain inside the full universe. -/
theorem far_step (n : ℕ) : Cut (w.far n) (w.far (n+1)) := by
  rw [w.same, w.same]
  exact (w.near_step n).later w.sub

end Walk

end TopologyByExample.Forcing.CaptureMixed
