/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanGuides.Internal
public import TopologyByExample.Forcing.PowerCollapse.Sequences

/-!
# Prediction along paths after a collapse

A family of dense tests is a relation on two sets of size ℵ₁. Each reading is a sequence
of that length of singletons of finite sets of natural numbers. Consequently a forcing
adding no sequences of length ω₁ adds no new tasks for a prediction system.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FanIteration

open TransitiveModel

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {A H R γ T g D Φ b v c X : ZFSet.{u}}

/-- An injection witnessing the bound on the number of choices remains an injection. -/
theorem Few.up (h : Few V X c) (hVW : V ⊆ W) (hc : c ∈ V) : Few W X c := by
  have he := insert_mem hc hc
  have hp := prod_mem he he
  obtain ⟨f, hf, hF, hi⟩ := h
  refine ⟨f, hVW hf, isFunc_mono hF ?_, fun x hx x' hx' y _ hy hy' ↦
    hi x hx x' hx' y (ZFSet.pair_mem_prod.mp (hF.1 hy)).2 hy hy'⟩
  intro y hy
  obtain ⟨hY, hs⟩ := (mem_powersetIn hp).mp hy
  exact (mem_powersetIn (hVW hp)).mpr ⟨hVW hY, hs⟩

private theorem reading_down (h : NoNewAleph1Sequences V W) (hF : finSeqs A ∈ V)
    (hi : HasInjectionIn W (finSeqs A) (aleph1In W)) (hΦ : Φ ∈ W) (hr : Reading W A Φ) :
    Φ ∈ V ∧ Reading V A Φ := by
  have hx (t) (ht : t ∈ finSeqs A) :
      ∃ x ∈ powersetIn V ZFSet.omega, x ⊆ dom t ∧ apply Φ t = {x} := by
    obtain ⟨x, _, hs, he⟩ := hr.2 t ht
    have hX := (mem_powersetIn (powersetIn_mem (M := W) omega_mem)).mp
      (apply_mem_codomain hr.1 ht)
    exact ⟨x, h.powersetIn_omega_eq ▸ hX.2 (he.symm ▸ ZFSet.mem_singleton.mpr rfl), hs, he⟩
  have hP := powersetIn_mem (M := V) omega_mem
  have hfn : ZFSet.IsFunc (finSeqs A) (powersetIn V (powersetIn V ZFSet.omega)) Φ := by
    refine isFunc_of_apply_mem (isFunction_of_isFunc hr.1) (dom_eq_of_isFunc hr.1) fun t ht ↦ ?_
    obtain ⟨x, hX, -, he⟩ := hx t ht
    rw [he]
    exact (mem_powersetIn hP).mpr ⟨singleton_mem (trans hP hX), fun _ hy ↦
      (ZFSet.mem_singleton.mp hy).symm ▸ hX⟩
  refine ⟨h.func_mem hF hi (powersetIn_mem hP) hΦ hfn, hfn, fun t ht ↦ ?_⟩
  obtain ⟨x, hX, h'⟩ := hx t ht
  exact ⟨x, trans hP hX, h'⟩

/-- Prediction along paths is preserved by extensions with no new sequences of length ω₁. -/
theorem GuidedIn.up (hp : GuidedIn V) (h : NoNewAleph1Sequences V W) : GuidedIn W := by
  have ho : aleph1In V ∈ V := aleph1In_mem
  have hF := finSeqs_mem_of_mem ho
  have hi := hasInjectionIn_finSeqs_card ho isCardinalIn_aleph1In omega_subset_aleph1In hF
  have hprod := prod_mem ho hF
  have hle := hasInjectionIn_prod_of_bounds ho isCardinalIn_aleph1In omega_subset_aleph1In ho
    hF (hasInjectionIn_refl ho) hi
  unfold GuidedIn Majorants at hp ⊢
  rw [h.aleph1In_eq, h.omegaFunsIn_eq]
  intro R hR
  obtain ⟨H, hH, hmaj, γ, hγ, hf, T, hT, ht⟩ := hp R hR
  refine ⟨H, h.subset hH, hmaj, γ, h.subset hγ, hf, T, h.subset hT,
    fun g hg hgf D hD hd Φ hΦ hr ↦ ?_⟩
  have hgV := h.mem _ ho g hg hgf
  have hDV := (h.small_mem hD hprod hd.1 (hasInjectionIn_trans hD (h.subset hprod)
    aleph1In_mem (hasInjectionIn_of_subset hD hd.1) (h.small_up hle))).1
  obtain ⟨hΦV, hr'⟩ := reading_down h hF (h.small_up hi) hΦ hr
  obtain ⟨δ, hδ, ha, hl, hc, b, hb, v, hv, he, hpath, ⟨hu, hn⟩, hm, hh⟩ :=
    ht g hgV hgf D hDV hd Φ hΦV hr'
  exact ⟨δ, hδ, ha, hl, hc, b, h.subset hb, v, h.subset hv, he, hpath, ⟨hu, fun n hn' ↦
    ⟨(hn n hn').1, (hn n hn').2.up h.subset
      (apply_mem hγ (apply_mem hb (trans omega_mem hn')))⟩⟩, hm, hh⟩

end TopologyByExample.Forcing.FanIteration
