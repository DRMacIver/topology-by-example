/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Walk.Scheme

/-!
# Consequences of the fused condition at the endpoint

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

namespace Walk

variable (w : Walk Λ X)

variable {task : ℕ → ZFSet.{u} → Prop}

/-- Following the label at a rung forces that label into the filter. -/
theorem follow (h : Fusion w.P w.P.P w.near w.value (w.move task) x p d S)
    (ha : At S n y q) (hd : w.P.Le r d) (hq : w.P.Le r q) : w.P.Le r y :=
  h.force ha (h.valid ha).1 hd hq (R := fun z ↦ w.P.Le z y) (.refl (h.valid ha).1)
    (fun _ _ _ _ _ _ hm hl ↦ hm.1.trans hl)
    (fun _ _ _ _ hl _ hb ↦ shadow_mono _ hl (ZFSet.mem_inter.mp (ZFSet.mem_sep.mp hb).1).2)

/-- At every step a label meeting that task is forced on a dense
set below the fused condition. -/
theorem meets (h : Fusion w.P w.P.P w.near w.value (w.move task) x p d S)
    (n : ℕ) (hu : w.Q.Le u d) : ∃ y, task n y ∧ w.Q.Compat u y := by
  have hd : d ∈ (later w.P w.sub).P := h.below.mem_left
  obtain ⟨v, -, hvd, hv⟩ := w.cut.below hd ⟨_, hu.mem_left, hu, .refl hu.mem_left⟩
  obtain ⟨y, q, hq, r, hr, hrv, hrq⟩ := h.meets hvd (n+1)
  obtain ⟨_, _, _, _, he⟩ := h.move hq
  have hry := w.follow h hq (hrv.trans hvd) hrq
  obtain ⟨t, ht, htr, htu⟩ := hv r hr hrv
  exact ⟨_, he.2, _, ht, htu, htr.trans (w.cut.mono hry)⟩

/-- The first order is the one at the specified starting cut. -/
theorem start_order (ha : w.a ∈ Λ.δ) (hs : w.a ⊆ w.i) :
    w.far 0 = Λ.old w.hg ha hs := by
  refine record_inj ((Λ.old_live w.hg (w.rung 0) (w.large 0)).code.symm.trans ?_)
  rw [w.s.first]
  exact (Λ.old_live w.hg ha hs).code

/-- One common strengthening works for every task. -/
theorem solve (ht : w.InternalTask task) (hp : w.Progress task)
    (ha : w.a ∈ Λ.δ) (hs : w.a ⊆ w.i)
    (hx : x ∈ w.Q.P) (hk : ∀ K ∈ w.lifted w.T, x ∈ K)
    (hm : p ∈ masters (Λ.old w.hg ha hs) (w.lifted w.T))
    (hr : p ∈ shadow (Λ.old w.hg ha hs) w.Q x) :
    ∃ d, w.Q.Le d p ∧ w.Q.Le d x ∧
      ∀ n u, w.Q.Le u d → ∃ y, task n y ∧ w.Q.Compat u y := by
  have hb : x ∈ w.front 0 := hk _ ((lifts_family _ _ _ _).mpr ⟨_, w.s.member 0, rfl⟩)
  have h := w.label hx hb
  have hv : w.ready 0 x p := by
    unfold ready
    rw [w.s.initial, w.start_order ha hs]
    exact ⟨hb, hm, hr⟩
  obtain ⟨d, S, hd⟩ := w.fuse ht hp h ((w.ready_iff h).mpr hv)
  exact ⟨_, w.cut.mono hd.below, w.cut.mono (w.follow hd hd.root (.refl hd.below.mem_left)
    hd.below), fun n _ hu ↦ w.meets hd n hu⟩

end Walk

end TopologyByExample.Forcing.CaptureMixed
