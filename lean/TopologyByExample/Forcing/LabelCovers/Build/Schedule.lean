/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Build.Spare
import TopologyByExample.Forcing.Cardinals.CountablePowers
import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.Model.ChoiceRecursion

/-!
# The recursion under the continuum hypothesis

List the requests by countable ordinals. At each stage handle the requests
listed so far and the reservations from the previously chosen sets.
Both families are countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers.Build

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {c a r : ZFSet.{u}}

theorem jobs_bound (h : CHIn V) : HasInjectionIn V (jobs V) (aleph1In V) := by
  have hp := powersetIn_mem (M := V) rndBinSeqs_mem
  have hw := powersetIn_mem (M := V) omega_mem
  have he := hasInjectionIn_powersetIn_of_hasInjectionIn (M := V)
    rndBinSeqs_mem omega_mem isCountableIn_rndBinSeqs
  have hc := hasInjectionIn_trans codes_mem hp aleph1In_mem
    (hasInjectionIn_of_subset codes_mem ZFSet.sep_subset)
    (hasInjectionIn_trans hp hw aleph1In_mem he h)
  exact hasInjectionIn_trans jobs_mem (funsIn_mem omega_mem codes_mem) aleph1In_mem
    (hasInjectionIn_of_subset jobs_mem ZFSet.sep_subset)
    (hasInjectionIn_funsIn_omega_of_inj_aleph1 h codes_mem hc)

/-- The requirements imposed on a new code. -/
def Step (V : Set ZFSet.{u}) [TransitiveModel V] (c a r T : ZFSet.{u}) : Prop :=
  ¬ Null T ∧ (∀ f ∈ jobs V, apply c f ∈ a → Escapes f T) ∧
    ∀ i ∈ a, ∀ F ∈ finSubsetsIn V (aleph1In V), F ⊆ a →
      ¬ Null (apply r i \ join r F) → ¬ Null ((apply r i \ join r F) \ T)

theorem def_step (hc : c ∈ V) : Definable3 V (Step V c) := by
  have ha : jobs V ∈ V := jobs_mem
  have hb : rndBinSeqs ∈ V := rndBinSeqs_mem
  have hf : finSubsetsIn V (aleph1In V) ∈ V := finSubsetsIn_mem aleph1In_mem
  unfold Step
  simp only [join, diff_eq]
  zfdef [def_null, def_escapes]

theorem do_step (hc : c ∈ V) (hi : IsInjection (jobs V) (aleph1In V) c)
    (ha : a ∈ aleph1In V) (hr : r ∈ V) (hf : ZFSet.IsFunc a (codes V) r) :
    ∃ T ∈ codes V, Step V c a r T := by
  obtain ⟨A, hm, hA, hs, hres⟩ := reserve_family ha hr hf
  let G := ZFSet.sep (fun f ↦ apply c f ∈ a) (jobs V)
  have hma := trans aleph1In_mem ha
  have hg : G ∈ V := sep_mem_of_definable (by zfdef) jobs_mem
  have hcg : IsCountableIn V G := by
    refine isCountableIn_of_hasInjectionIn hg hma ?_ (isCountableIn_of_mem_aleph1In ha)
    refine hasInjectionIn_of_selector hg hma (P := fun f i ↦ apply c f = i) (by zfdef)
      (fun f h ↦ ⟨_, (ZFSet.mem_sep.mp h).2, rfl⟩) fun f h f' h' i _ he he' ↦ ?_
    exact hi.apply_inj (ZFSet.mem_sep.mp h).1 (ZFSet.mem_sep.mp h').1 (he.trans he'.symm)
  obtain ⟨T, ht, hn, he⟩ := simultaneous (union_mem hm hg) (isCountableIn_union hm hg hA hcg)
    (fun _ h ↦ (ZFSet.mem_union.mp h).elim (fun h ↦ hs h) (fun h ↦ (ZFSet.mem_sep.mp h).1))
  refine ⟨T, ht, hn, fun f h h' ↦ he f (ZFSet.mem_union.mpr
    (.inr (ZFSet.mem_sep.mpr ⟨h, h'⟩))), fun i h F hF hs' ↦ ?_⟩
  obtain ⟨hfm, _, hff⟩ := (mem_finSubsetsIn aleph1In_mem).mp hF
  obtain ⟨f, hfa, hu⟩ := hres i h F ((mem_finSubsetsIn hma).mpr ⟨hfm, hs', hff⟩)
  exact hu.spare (he f (ZFSet.mem_union.mpr (.inl hfa)))

theorem schedule (h : CHIn V) :
    ∃ c ∈ V, IsInjection (jobs V) (aleph1In V) c ∧
      ∃ r ∈ funsIn V (aleph1In V) (codes V),
        ∀ a ∈ aleph1In V, Step V c a (restrict r a) (apply r a) := by
  obtain ⟨c, hc, hi⟩ := jobs_bound h
  exact ⟨c, hc, hi, exists_ord_seq_of_step aleph1In_mem isOrdinal_aleph1In codes_mem
    (mem_codes.mpr code_bot) (def_step hc) (fun _ ha _ hr hf _ ↦ do_step hc hi ha hr hf)⟩

end TopologyByExample.Forcing.LabelCovers.Build
