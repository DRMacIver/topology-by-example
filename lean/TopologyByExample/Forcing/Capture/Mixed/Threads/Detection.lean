/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Capture.Mixed.Threads.Fusion

/-!
# Testing a fused condition by its late projections

One can recompute the projections in a larger universe without
needing any new threads there. The old points still detect the order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureThreads

open TransitiveModel CaptureCuts

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H K L S T X Y Z a b c d e f i j k l m n p q r t u v w x y z α β γ δ : ZFSet.{u}}
  {G J : Set ZFSet.{u}}

/-- At a single cut inclusion of projections transfers compatibility
with every condition belonging to that cut. -/
theorem compat_of_subset (h : Cut Q R) (hp : p ∈ Q.P)
    (hs : shadow Q R x ⊆ shadow Q R y) (hx : R.Compat p x) : R.Compat p y := by
  obtain ⟨r, hr, hv⟩ := (over_shadow h hp).mpr hx
  exact (over_shadow h hp).mp ⟨_, hs hr, hv⟩

/-- Compare at any cofinal family of cuts. -/
theorem Detected.compare (h : Detected P R) (hx : x ∈ R.P) (hy : y ∈ R.P)
    (hs : ∀ p ∈ P.P, ∃ Q, Cut Q R ∧ p ∈ Q.P ∧ shadow Q R x ⊆ shadow Q R y) :
    R.Le x y := by
  refine h.test hx hy fun p hp hv ↦ ?_
  obtain ⟨_, e, hq, he⟩ := hs _ hp
  exact compat_of_subset e hq he hv

/-- Compare a Boolean piece with a principal value by looking at arbitrarily late cuts. -/
theorem Detected.piece (h : Detected P R) (ha : A ⊆ R.P) (hy : y ∈ R.P)
    (hs : ∀ p ∈ P.P, ∃ Q, Cut Q R ∧ p ∈ Q.P ∧ cover Q R A ⊆ shadow Q R y) :
    A ⊆ shadow R R y := by
  intro x hx
  refine shadow_mono R (h.compare (ha hx) hy fun p hp ↦ ?_) (self_shadow (ha hx))
  obtain ⟨Q, e, hq, he⟩ := hs _ hp
  exact ⟨_, e, hq, fun _ hv ↦ he (shadow_sub Q R hx hv)⟩

/-- A projection prescribed at all sufficiently late cuts forces the target
even on a piece selected at an earlier cut. -/
theorem Detected.on_piece (h : Detected P R) (hy : y ∈ R.P)
    (ha : Value Q A)
    (hs : ∀ p ∈ P.P, ∃ F, Cut Q F ∧ Cut F R ∧ p ∈ F.P ∧
      shadow F R x ∩ cover F F A ⊆ shadow F R y) :
    shadow R R x ∩ cover R R A ⊆ shadow R R y := by
  refine h.piece (((Cut.refl R).principal x).inter (hull R A)).sub hy fun p hp ↦ ?_
  obtain ⟨F, g', e, hp', hv⟩ := hs _ hp
  refine ⟨F, e, hp', ?_⟩
  rw [← e.image_hull (show A ⊆ F.P from fun _ hv ↦ g'.sub (ha.sub hv)),
    e.restrict ((Cut.refl R).principal x) (hull F A), e.project_shadow (.refl R)]
  exact hv

/-- Each old condition occurs after every specified index of the schedule. -/
theorem Schedule.eventually {U : ℕ → ForcingPoset V} {v : ℕ → ZFSet.{u}}
    (h : Schedule P D U v) (s : System P D) (hp : p ∈ P.P) (m : ℕ) :
    ∃ n, m ≤ n ∧ p ∈ (U n).P := by
  obtain ⟨Q, he, hq⟩ := s.bounded _ hp
  obtain ⟨l, e⟩ := h.cofinal _ he
  exact ⟨max m l, le_max_left _ _, (h.mono (le_max_right _ _)).sub (e.sub hq)⟩

end TopologyByExample.Forcing.CaptureThreads
