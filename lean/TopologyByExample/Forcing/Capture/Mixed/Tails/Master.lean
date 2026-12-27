/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Bounds.Dense
public import TopologyByExample.Forcing.Capture.Mixed.Walk.Models

/-!
# Recognizing master conditions at a bounded cut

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

open NoNewReals (names mem_names)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P Q R : ForcingPoset V} {Φ : Recipe.{u}} {G J H' : Set ZFSet.{u}}
  {A B C D E F H I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}
  {η ν ξ : ℕ → ZFSet.{u}} {m n : ℕ}
  {Λ : Layout M}

/-- Predensity of a set of old conditions can be tested in the old order. -/
theorem predense_from_cut (c : Cut P Q) (hy : y ∈ P.P)
    {B : ZFSet.{u} → Prop} (hb : ∀ r, P.Le r y → ∃ x ∈ P.P, B x ∧ P.Compat r x)
    (hl : Q.Le u y) : ∃ x, B x ∧ Q.Compat u x := by
  obtain ⟨r, hr, hl', h⟩ := c.below hy ⟨_, hl.mem_left, hl, .refl hl.mem_left⟩
  obtain ⟨x, _, hx, z, hz, hzr, hzx⟩ := hb r hl'
  obtain ⟨v, hv, hvz, hvu⟩ := h z hz hzr
  exact ⟨_, hx, _, hv, hvu, hvz.trans (c.mono hzx)⟩

namespace Walk

variable (w : Walk Λ X)

/-- The restricted density test at the smaller cut. -/
theorem dense (hk : K ∈ w.T) (hd : D ∈ Λ.view w.hg K) :
    w.Q.IsDense D ↔ ∀ p ∈ w.P.P, p ∈ w.seen K →
      ∃ q ∈ w.P.P, q ∈ w.seen K ∧ q ∈ D ∧ w.P.Le q p := by
  have h := w.knows hk
  rw [dense_iff h.toModel h.points h.order hd]
  have hv {p} (hp : p ∈ w.seen K) : p ∈ w.P.P := by
    rw [w.visible hk] at hp
    exact (ZFSet.mem_inter.mp hp).1
  constructor
  · intro hh p hp hm
    obtain ⟨q, hq, hl⟩ := hh _ hm
    obtain ⟨ha, hb⟩ := ZFSet.mem_inter.mp hq
    exact ⟨_, hv hb, hb, ha, (w.cut.le (hv hb) hp).mp hl⟩
  intro hh p hp
  obtain ⟨q, _, hq, hd, hl⟩ := hh p (hv hp) hp
  exact ⟨_, ZFSet.mem_inter.mpr ⟨hd, hq⟩, w.cut.mono hl⟩

/-- Masterhood over the late model as a test on the smaller order. -/
theorem test (hk : K ∈ w.T) (hy : y ∈ w.P.P) :
    IsNGenericIn w.full.carrier w.Q (Λ.view w.hg K) y ↔
      ∀ b ∈ K, b ∈ names (Λ.hor w.hi) K →
        (∀ p ∈ w.P.P, p ∈ w.seen K →
          ∃ q ∈ w.P.P, q ∈ w.seen K ∧ q ∈ val w.G b ∧ w.P.Le q p) →
        ∀ r ∈ w.P.P, w.P.Le r y →
          ∃ x ∈ w.P.P, x ∈ w.seen K ∧ x ∈ val w.G b ∧ w.P.Compat r x := by
  constructor
  · intro hm b hb hn hd r hr hl
    have hd' : val w.G b ∈ Λ.view w.hg K :=
      (mem_genericSubmodel_iff _ w.hg.one_mem).mpr ⟨_, hb, (mem_names.mp hn).2, rfl⟩
    have hh := w.knows hk
    have he : val w.G b ∩ w.Q.P ∈ Λ.view w.hg K :=
      hh.toModel.sep hd' (PureDelta0.mem 0 1) [w.Q.P] (by simp [hh.points])
        (P := fun p ↦ p ∈ w.Q.P) (fun _ _ ↦ Iff.rfl)
    have hd'' : w.Q.IsDense (val w.G b ∩ w.Q.P) := by
      intro p hp
      obtain ⟨x, hx, hxp⟩ := (w.dense hk hd').mpr hd p hp
      exact ⟨_, ZFSet.mem_inter.mpr ⟨hx, hxp.mem_left⟩, hxp⟩
    obtain ⟨x, hx, hcx⟩ := hm.2 _ he (fun _ h ↦ (ZFSet.mem_inter.mp h).2) hd'' r (w.cut.mono hl)
    obtain ⟨hD, hK⟩ := ZFSet.mem_inter.mp hx
    obtain ⟨hdx, hq⟩ := ZFSet.mem_inter.mp hD
    have hseen : x ∈ w.seen K := ZFSet.mem_inter.mpr ⟨hq, hK⟩
    have hv := hseen
    rw [w.visible hk] at hv
    have hxp := (ZFSet.mem_inter.mp hv).1
    exact ⟨_, hxp, hseen, hdx, w.cut.reflect hr hxp hcx⟩
  intro h
  refine ⟨w.cut.sub hy, fun D hd _ hd' u hu ↦ ?_⟩
  have hden := (w.dense hk hd).mp hd'
  obtain ⟨b, hb, hn, rfl⟩ := (mem_genericSubmodel_iff _ w.hg.one_mem).mp hd
  have hl := h b hb (mem_names.mpr ⟨hb, hn⟩) hden
  obtain ⟨x, ⟨hx, hD⟩, hh⟩ := predense_from_cut w.cut hy
    (B := fun x ↦ x ∈ w.seen K ∧ x ∈ val w.G b) (fun r hr ↦ by
      obtain ⟨x, hxp, hx, hd, hc⟩ := hl r hr.mem_left hr
      exact ⟨_, hxp, ⟨hx, hd⟩, hc⟩) hu
  exact ⟨_, ZFSet.mem_inter.mpr ⟨hD, (ZFSet.mem_inter.mp hx).2⟩, hh⟩

end Walk

end TopologyByExample.Forcing.CaptureMixed
