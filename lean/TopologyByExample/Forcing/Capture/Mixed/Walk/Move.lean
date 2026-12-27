/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Walk.Scheme

/-!
# Advancing the prefix while the set of models decreases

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

/-- The lift is monotone in the collection of models. -/
theorem family_mono (P : ForcingPoset V) (G : Set ZFSet.{u}) (hs : T ⊆ S) :
    family P G T ⊆ family P G S := by
  intro N hn
  obtain ⟨K, hk, rfl⟩ := (lifts_family _ _ _ _).mp hn
  exact (lifts_family _ _ _ _).mpr ⟨_, hs hk, rfl⟩

/-- Masterhood for fewer models follows immediately. -/
theorem masters_anti (P : ForcingPoset V) (hs : T ⊆ S) : masters P S ⊆ masters P T := by
  intro p hp
  obtain ⟨hv, hh⟩ := mem_masters.mp hp
  exact mem_masters.mpr ⟨hv, fun _ h ↦ hh _ (hs h)⟩

namespace Walk

variable (w : Walk Λ X)

variable {task : ℕ → ZFSet.{u} → Prop}

/-- The earlier induction assertion applies to the next tail,
transported to the endpoint. -/
theorem interval (n : ℕ) :
    Interval (w.far n) (w.far (n+1)) (w.lifted (w.s.tail (n+1))) := by
  obtain ⟨hu, hw, -⟩ := w.history.prior _ (w.earlier (n+1)) (w.rung (n+1))
  refine hw.across w.hg (w.rung n) (w.step n) (w.large (n+1)) (w.large n) hu
    w.history.transfer (w.s.tail_chain (n+1)) (fun K hK ↦ ?_) (lifts_family _ _ _)
  exact ⟨(w.params K (ZFSet.mem_sep.mp hK).1).1, (w.params K (ZFSet.mem_sep.mp hK).1).2,
    w.s.inside hK, w.s.inside (w.s.decrease n hK)⟩

/-- Once the task is met in the next model, advance the prefix
using the induction hypothesis at the next cut. -/
theorem progress (h : ∀ n, ∀ x ∈ w.Q.P, ∀ p, w.ready n x p →
    ∃ y ∈ w.front (n + 1), w.Q.Le y x ∧ task n y ∧
      ∃ r, (w.far n).Le r p ∧ r ∈ shadow (w.far n) w.Q y) : w.Progress task := by
  intro n x hx p hp
  obtain ⟨y, hy, hyx, ht, r, hr, hs⟩ := h _ _ hx p hp
  have ht' := w.history.guide.lifted w.hg (w.s.tail_chain (n+1))
    (fun K hK ↦ w.params K (ZFSet.mem_sep.mp hK).1) (lifts_family _ _ _)
  have hne : ∃ K, K ∈ w.lifted (w.s.tail (n+1)) :=
    ⟨_, (lifts_family _ _ _ _).mpr ⟨_, w.s.head (n+1), rfl⟩⟩
  have hk : ∀ K ∈ w.lifted (w.s.tail (n+1)),
      Knows (w.far n) w.θ K ∧ Knows (w.far (n+1)) w.θ K ∧ Knows w.Q w.θ K := by
    intro K hK
    obtain ⟨N, hn, rfl⟩ := (lifts_family _ _ _ _).mp hK
    have hv := (ZFSet.mem_sep.mp hn).1
    exact ⟨w.knows_old hv (w.s.inside (w.s.decrease _ hn)), w.knows_old hv (w.s.inside hn),
      w.knows hv⟩
  obtain ⟨q, hq, hqr, hs'⟩ := (w.interval n).next (w.far_step n) (w.far_cut (n+1)) ht'
    hne hk (w.common hy) (masters_anti _ (family_mono _ _ (w.s.decrease n))
      ((masters_value _ _).down hr hp.2.1)) hs
  exact ⟨_, hyx, ht, _, hqr.trans ((w.far_step _).mono hr), hy, hq, hs'⟩

end Walk

end TopologyByExample.Forcing.CaptureMixed
