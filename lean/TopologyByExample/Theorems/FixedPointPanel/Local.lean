/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPanel.Arch
public import TopologyByExample.Theorems.FixedPointPanel.Switch
import TopologyByExample.Theorems.FixedPointPanel.Stretch
import TopologyByExample.Theorems.FixedPointPanel.Nearby
import TopologyByExample.Theorems.FixedPointPanel.Protect
import Mathlib.Tactic.Linarith

/-!
# Small changes between two stationary cuts

Given an arc moving in a family of charts, choose two stationary
cuts. Near a chosen time the change between them takes just two
panels, even if either complementary piece has already moved.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Panel

open TorusTrick Real

variable {X T : Type} [TopologicalSpace X] [TopologicalSpace T]

private theorem switch_of_comparison {O : Set X} {σ τ : ℝ → X} {e : E → X} {c ρ : ℝ}
    (hc : 0 < c) (hρ : c < ρ) (m : ℝ ≃o ℝ)
    (ha : 0 < m (-ρ)) (hb : m ρ < 1) (he : IsOpenEmbedding e)
    (ho : ∀ x, ‖x‖ ≤ ρ → e x ∈ O) {G : E ≃ₜ E} (hG : ∀ x, c ≤ ‖x‖ → G x = x)
    (hs : ∀ s, σ s = e (axis (m.symm s)))
    (ht : ∀ s, |m.symm s| ≤ ρ → τ s = e (G (axis (m.symm s))))
    (hclear : ∀ x, ‖x‖ < ρ → ∀ u ∈ Icc (0 : ℝ) 1, ρ ≤ |m.symm u| → e x ≠ τ u) :
    Switch O σ τ (m (-ρ)) (m ρ) := by
  intro β γ hmix hβ hγ hout
  have hep (s : ℝ) (h : |m.symm s| = ρ) : β s = σ s ∧ γ s = τ s := by
    have hm := (parameter_closed m s).mpr h.le
    have hu : s ∈ Icc (0 : ℝ) 1 := ⟨ha.le.trans hm.1, hm.2.trans hb.le⟩
    have heq : τ s = σ s := by
      rw [ht s h.le, hs, hG _ (by rw [norm_axis, h]; exact hρ.le)]
    have heq' := (hmix s hu).elim id (·.trans heq)
    exact ⟨heq', (hout (mt (parameter_open m s).mp h.not_lt)).symm.trans
      (heq'.trans heq.symm)⟩
  have hβ' (s : ℝ) (h : |m.symm s| ≤ ρ) : β s = e (axis (m.symm s)) := by
    rw [← hs]
    rcases h.eq_or_lt with h | h
    · exact (hep s h).1
    exact hβ ((parameter_open m s).mpr h)
  have hγ' (s : ℝ) (h : |m.symm s| ≤ ρ) : γ s = e (G (axis (m.symm s))) := by
    rw [← ht s h]
    rcases h.eq_or_lt with h | h
    · exact (hep s h).2
    exact hγ ((parameter_open m s).mpr h)
  have hsep (x) (hx : ‖x‖ < ρ) (u) (hu : u ∈ Icc (0 : ℝ) 1)
      (hr : ρ ≤ |m.symm u|) : e x ≠ β u := by
    rcases hmix u hu with h | h
    · rw [h, hs]
      intro hh
      rw [he.injective hh, norm_axis] at hx
      exact hx.not_ge hr
    rw [h]
    exact hclear x hx u hu hr
  obtain ⟨η, h₁, h₂⟩ := two_panels hc hρ m ha hb he ho hG hβ' hγ'
    (fun u _ hr ↦ hout (mt (parameter_open m u).mp hr.not_gt)) hsep
  exact .tail (.single h₁) h₂

/-- Factor a small change between stationary cuts. Only the
subarc between the cuts at the chosen time must lie in `O`. -/
theorem local_switch [T2Space X] {F : T → E → X} {W : Set E} {O : Set X} {a b : ℝ}
    (he : ∀ u, IsOpenEmbedding (F u)) (hf : Continuous fun p : T × E ↦ F p.1 p.2)
    (t : T) (hW : IsOpen W) (hfix : ∀ u x, x ∈ W → F u x = F t x)
    (hO : IsOpen O) (ha : 0 < a) (hab : a < b) (hb : b < 1)
    (hl : axis a ∈ W) (hr : axis b ∈ W)
    (ho : ∀ s ∈ Icc a b, F t (axis s) ∈ O) :
    ∀ᶠ u in 𝓝 t, Switch O (F t ∘ axis) (F u ∘ axis) a b := by
  let ρ := π / 8
  have hp : 0 < ρ := by unfold ρ; positivity
  obtain ⟨m, hma, hmb⟩ := reparametrize hp hab
  obtain ⟨R, _, hcmp⟩ := local_comparison (X := X) (T := T)
  have ho' (s : ℝ) (hs : |s| ≤ ρ) : axis (m s) ∈ F t ⁻¹' O := by
    apply ho
    rw [← hma, ← hmb, parameter_closed, OrderIso.symm_apply_apply]
    exact hs
  obtain ⟨d, H, hd, hdρ, hH, hin, hout⟩ :=
    fit (hO.preimage (he t).continuous) hW hp R m ho' (by rwa [hma]) (by rwa [hmb])
  obtain ⟨c, hdc, hc⟩ := exists_between hdρ
  let Q (u : T) := F u ∘ H
  have hQ (u : T) : IsOpenEmbedding (Q u) := (he u).comp H.isOpenEmbedding
  have hq : Continuous (fun p : T × E ↦ Q p.1 p.2) :=
    hf.comp (continuous_fst.prodMk (H.continuous.comp continuous_snd))
  have hvar (u : T) (s : ℝ) : (F u ∘ axis) s = Q u (axis (m.symm s)) := by
    unfold Q
    rw [comp_apply, comp_apply, hH, OrderIso.apply_symm_apply]
  have hprotect := protect (σ := fun u ↦ F u ∘ axis)
    (hf.comp (continuous_fst.prodMk (continuous_axis.comp continuous_snd)))
    (hQ t) m t (hvar t) (hW.preimage continuous_axis)
    (fun u s hs ↦ hfix u _ hs) (by rw [hma]; exact hl) (by rw [hmb]; exact hr)
  have hcomp := hcmp hQ hq t d c hd hdc hc fun u x hx hy hz ↦ hfix u _ (hout x hx hy hz)
  filter_upwards [hprotect, hcomp] with u hu h
  obtain ⟨G, hG, hg, _⟩ := h
  rw [← hma, ← hmb]
  exact switch_of_comparison (hd.trans hdc) hc m (hma.symm ▸ ha) (hmb.symm ▸ hb)
    (hQ t) hin hG (hvar t) (fun s hs ↦ (hvar u s).trans (hg _ hs).symm) hu

end TopologyByExample.FixedPointIndex.Panel
