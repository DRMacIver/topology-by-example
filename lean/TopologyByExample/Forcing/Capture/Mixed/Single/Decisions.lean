/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Cuts.Suborder
public import TopologyByExample.Forcing.Capture.Mixed.Marks.Thin

/-!
# Deciding the trace of a pattern filter on a model

Let `K` be countable. A condition `p` decides the trace of the generic filter on `K` if each
condition of `K` which is compatible with `p` is compatible with all stronger conditions
(`Decides`). If the poset has the countable chain condition and adds no countable sets, then the
ground model has a countable predense family of deciding conditions (`decisions`).

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset

open CaptureCuts
open CaptureMarks (Quiet)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P Q R : ForcingPoset V} {G J H' : Set ZFSet.{u}}
  {A B C D E F H I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}
  {η ν ξ : ℕ → ZFSet.{u}} {m n : ℕ}
  {U : ForcingPoset V}

/-- Below a deciding condition, every model pattern compatible
with it remains compatible with all stronger conditions. -/
def Decides (P : ForcingPoset V) (K p : ZFSet.{u}) :=
  ∀ x ∈ K, x ∈ P.P → P.Compat p x → ∀ q ∈ P.P, P.Le q p → P.Compat q x

/-- This property persists on strengthening. -/
theorem Decides.mono (h : Decides P K p) (hl : P.Le r p) : Decides P K r := by
  intro x hx hp hh q hq hqr
  obtain ⟨u, hu, hur, hux⟩ := hh
  exact h x hx hp ⟨_, hu, hur.trans hl, hux⟩ q hq (hqr.trans hl)

/-- A predense countable collection of decisions can be chosen
before the horizontal iteration. -/
theorem decisions {P : ForcingPoset M.carrier} (hc : HasCCC M.carrier P) (hf : Quiet P)
    (hk : K ∈ M.carrier) (hK : IsCountableIn M.carrier K) :
    ∃ A ∈ M.carrier, A ⊆ P.P ∧ IsCountableIn M.carrier A ∧
      (∀ p ∈ A, Decides P K p) ∧ ∀ v ∈ P.P, ∃ p ∈ A, P.Compat v p := by
  have hp := P.P_mem
  have hd : Definable1 M.carrier (Decides P K) := by
    unfold Decides
    zfdef [definable_le P, def_compat P]
  have ht (G) (hg : IsGeneric P G) : ∃ p ∈ G, Decides P K p := by
    let g := K ∩ genericSet P G
    have he (x) : x ∈ g ↔ x ∈ K ∧ x ∈ G := by
      unfold g
      rw [ZFSet.mem_inter, mem_genericSet hg.subset]
    have hs : g ⊆ K := fun _ hx ↦ (ZFSet.mem_inter.mp hx).1
    have h := hf G hg
    have hw : g ∈ (M.extend P hg).carrier :=
      inter_mem (h.sub hk) (genericSet_mem_genericExtension _ hg.toIsFilter)
    have hv := h.old _ hk _ hw hs (isCountableIn_of_subset hw (h.sub hk) hs (h.up hK))
    let R (p : ZFSet.{u}) := ∀ x ∈ K, x ∈ P.P →
      (P.Le p x → x ∈ g) ∧ (x ∈ g → P.Compat p x)
    have hR : Definable1 M.carrier R := by
      unfold R
      zfdef [definable_le P, def_compat P]
    obtain ⟨p, hpg, ha⟩ := CapturePatterns.eventually_below hg hR fun p hpg x hx hxp ↦ by
      refine ⟨fun hl ↦ (he _).mpr ⟨hx, hg.upward hpg hxp hl⟩, fun hxg ↦ ?_⟩
      obtain ⟨r, hr, hrp, hrx⟩ := hg.directed hpg ((he _).mp hxg).2
      exact ⟨_, hg.subset hr, hrp, hrx⟩
    refine ⟨_, hpg, fun x hx hxp hh q hq hqp ↦ ?_⟩
    obtain ⟨r, hr, hrp, hrx⟩ := hh
    exact (ha q hq hqp x hx hxp).2 ((ha r hr hrp x hx hxp).1 hrx)
  obtain ⟨A, ha, hs, hv, hh, hg⟩ := CaptureEvents.pieces hc hd
    (fun _ _ hl h ↦ h.mono hl) ht
  refine ⟨_, ha, hs, hv, hh, fun v hv ↦ ?_⟩
  obtain ⟨G, hG, hvg⟩ := exists_generic M P hv
  obtain ⟨p, hpa, hpg⟩ := hg G hG
  obtain ⟨r, hr, hrv, hrp⟩ := hG.directed hvg hpg
  exact ⟨_, hpa, _, hG.subset hr, hrv, hrp⟩

end TopologyByExample.Forcing.CaptureMixed
