/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Vertices.Thin
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Simultaneous localization in every finite power

Given any internal sequence of predense families, bound the stages witnessing
the existence of sealed subfamilies. Choose a sequence of those subfamilies.
At every sufficiently late stage all are predense, so the localization job
succeeds when it recurs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureVertices

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {m D p γ α : ZFSet.{u}}

/-- At all coordinates one may enlarge the family being localized. -/
theorem Localized.mono {E : ZFSet.{u}} (h : Localized V m γ E p)
    (hs : ∀ j ∈ ZFSet.omega.{u}, apply E j ⊆ apply D j) : Localized V m γ D p := by
  intro j hj
  obtain ⟨A, ha, hA, hi, hc⟩ := h j hj
  exact ⟨A, ha, fun _ h ↦ hs _ hj (hA h), hi, hc⟩

namespace Construction

variable (c : Construction V)

/-- A sequence of countable subfamilies sealed before one countable bound. -/
theorem thin_sequence (hm : m ∈ ZFSet.omega) (hd : D ∈ V)
    (hD : ∀ j ∈ ZFSet.omega.{u}, Predense c.J m (apply D j)) :
    ∃ β ∈ aleph1In V, ∃ E ∈ funsIn V ZFSet.omega (cntSubsetsIn V (finSeqs (sacksP V))),
      ∀ j ∈ ZFSet.omega.{u}, apply E j ⊆ apply D j ∧ ZFSet.pair m (apply E j) ∈
        earlier c.sequence β := by
  have hω := omega_mem (M := V)
  have hv := trans hω hm
  have h₁ := trans hω (zfNat_mem_omega 1)
  have hseq := c.all.mem
  have hfs := finSeqs_mem_of_mem (sacksP_mem (M := V))
  let C := cntSubsetsIn V (finSeqs (sacksP V))
  have hc : C ∈ V := cntSubsetsIn_mem hfs
  let R (j ξ : ZFSet.{u}) := ∃ A ∈ C, A ⊆ apply D j ∧ ZFSet.pair m A ∈ marks c.sequence ξ
  have hr : Definable2 V R := by unfold R marks; zfdef
  obtain ⟨β, hβ, h⟩ := exists_countable_bound hω isCountableIn_omega hr fun j hj ↦ by
    have hp := hD j hj
    obtain ⟨δ, hδ, A, ha, hs, hca, he⟩ := c.thin hm (apply_mem hd (trans hω hj)) hp
    exact ⟨_, hδ, A, (mem_cntSubsetsIn hfs).mpr ⟨ha, fun _ h ↦
      mem_finSeqs.mpr ⟨_, hm, isFunc_mono_right (hp.1 _ (hs h)) c.forest.sub⟩, hca⟩, hs, he⟩
  have hk := history_mem 1 (empty_mem V) _ (trans aleph1In_mem hβ) _ hseq
  have ht : Definable2 V fun j A ↦ A ⊆ apply D j ∧ ZFSet.pair m A ∈
      history ∅ 1 β c.sequence := by zfdef
  obtain ⟨E, he, hef, h⟩ := exists_selector_of_definable hω hc ht fun _ hj ↦ by
    obtain ⟨ξ, hξ, A, ha, hs, he⟩ := h _ hj
    exact ⟨A, ha, hs, marks_earlier hξ he⟩
  exact ⟨_, hβ, E, (mem_funsIn hω hc).mpr ⟨he, hef⟩, h⟩

/-- Any sequence of predense families has a refinement with finite covers
of the required sizes at every coordinate. -/
theorem localize (hm : m ∈ ZFSet.omega) (hp : ZFSet.IsFunc m c.J p)
    (hγ : γ ∈ V) (hg : Growing γ) (hd : D ∈ V)
    (hD : ∀ j ∈ ZFSet.omega.{u}, Predense c.J m (apply D j)) :
    ∃ r, ZFSet.IsFunc m c.J r ∧ Below m r p ∧ Localized V m γ D r := by
  obtain ⟨β, hβ, E, he, h⟩ := c.thin_sequence hm hd hD
  obtain ⟨η, hη, hp'⟩ := c.appears hm hp
  obtain ⟨δ, hδ, hβδ, hηδ⟩ := exists_mem_aleph1In_above hβ hη
  have hjob : jobCode m p γ E ∈ jobs V :=
    ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨hm, mem_finSeqs.mpr ⟨_, hm, isFunc_mono_right hp c.forest.sub⟩⟩,
      ZFSet.pair_mem_prod.mpr ⟨(mem_funsIn omega_mem omega_mem).mpr ⟨hγ, hg.1⟩, he⟩⟩
  obtain ⟨α, hα, hδα, hat⟩ := c.plan.job.late jobs_mem hjob hδ
  have hβ' := sub_stage hα hδα hβδ
  have hη' := sub_stage hα hδα hηδ
  have hEv := trans (funsIn_mem omega_mem
    (cntSubsetsIn_mem (finSeqs_mem_of_mem sacksP_mem))) he
  have hdue : c.plan.Due α (c.before α) m p γ E := by
    refine ⟨hat, isFunc_mono_right hp' (trees_prior hη'), hg, fun _ hj ↦ ⟨hm, ?_⟩⟩
    exact ((c.segment hα).seals.get (history_mono (sub_stage hα hβ') (h _ hj).2)).2.2
  obtain ⟨r, -, hr, hle, hloc⟩ := (c.all.step _ hα).acted m hm p
    (func_mem hm c.forest.mem hp) _ hγ E hEv hdue
  exact ⟨r, isFunc_mono_right hr (trees_prior hα), hle, hloc.mono fun _ hj ↦ (h _ hj).1⟩

end Construction

end TopologyByExample.Forcing.CaptureVertices
