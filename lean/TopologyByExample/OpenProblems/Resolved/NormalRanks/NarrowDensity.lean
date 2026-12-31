/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalRanks.NarrowDistributive
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The domains of conditions in a generic filter

To reach a given ordinal below the successor, enumerate its
predecessors using at most ℵω indices and meet the corresponding
dense requirements simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Narrow

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

theorem dense (δ : ZFSet.{u}) : δ ∈ height M →
    ∀ b ∈ pool M, ∃ p ∈ pool M, b ⊆ p ∧ δ ∈ dom p := by
  induction δ using ZFSet.inductionOn with
  | h δ ih =>
    intro hδ b hb
    obtain ⟨e, he, hu⟩ := hasInjectionIn_of_mem_cardSuccIn width_mem hδ
    let R (i p : ZFSet.{u}) := ∀ γ ∈ δ, pair γ i ∈ e → γ ∈ dom p
    have hr : Definable2 M R := by
      have := trans height_mem hδ
      unfold R
      zfdef
    have hm (i) (_hi : i ∈ width M) (p) (_hp : p ∈ pool M) (q) (_hq : q ∈ pool M)
        (hs : p ⊆ q) (h : R i p) : R i q :=
      fun γ hγ hpair ↦ finSeqs_subset_dom_of_subset hs (h γ hγ hpair)
    have hd (i) (hi : i ∈ width M) (p) (hp : p ∈ pool M) :
        ∃ q ∈ pool M, p ⊆ q ∧ R i q := by
      by_cases h : ∃ γ ∈ δ, pair γ i ∈ e
      · obtain ⟨γ, hγ, hpair⟩ := h
        obtain ⟨q, hq, hs, hh⟩ := ih γ hγ (height_ord.subset_of_mem hδ hγ) p hp
        refine ⟨q, hq, hs, fun α hα hp' ↦ ?_⟩
        rwa [hu.2 α hα γ hγ i hi hp' hpair]
      exact ⟨p, hp, subset_rfl, fun γ hγ hp' ↦ (h ⟨γ, hγ, hp'⟩).elim⟩
    obtain ⟨p, hp, hbp, h⟩ := meet hr hm hd hb
    have hs : δ ⊆ dom p := by
      intro γ hγ
      obtain ⟨i, hpair⟩ := (hu.1.2 γ hγ).exists
      exact h i (pair_mem_prod.mp (hu.1.1 hpair)).2 γ hγ hpair
    rcases (height_ord.mem hδ).mem_trichotomous (mem_pool.mp hp).2.dom_ord with h | h | h
    · exact ⟨p, hp, hbp, h⟩
    · obtain ⟨q, hq, hpq, ht, _⟩ := append hp (empty_mem _) (empty_subset _) small_zero
      exact ⟨q, hq, hbp.trans hpq, h.symm ▸ ht ▸ (mem_pool.mp hq).2.last⟩
    exact (mem_irrefl _ (hs h)).elim

theorem covers {G : Set ZFSet.{u}} (hG : IsGeneric (poset M) G) {δ : ZFSet.{u}}
    (hδ : δ ∈ height M) : ∃ p ∈ G, δ ∈ dom p := by
  let D := ZFSet.sep (fun p ↦ δ ∈ dom p) (pool M)
  have hd : D ∈ M := by
    have := trans height_mem hδ
    exact sep_mem_of_definable (by zfdef) pool_mem
  have hde : (poset M).IsDense D := by
    intro b hb
    obtain ⟨p, hp, hsub, h⟩ := dense δ hδ b hb
    exact ⟨p, mem_sep.mpr ⟨hp, h⟩, le_iff.mpr ⟨hp, hb, hsub⟩⟩
  obtain ⟨p, hp, h⟩ := hG.meets_dense D hd hde
  exact ⟨p, hp, (mem_sep.mp h).2⟩

theorem generic_function {G : Set ZFSet.{u}} (hG : IsGeneric (poset M) G)
    [TransitiveModel (genericExtension M (poset M).P G)] :
    ∃ p ∈ genericExtension M (poset M).P G,
      IsFunction p ∧ dom p = height M ∧ ∀ δ ∈ height M, GoodAt M p δ := by
  let p := sUnion (genericSet (poset M) G)
  have hpm := sUnion_mem (genericSet_mem_genericExtension (poset M) hG.toIsFilter)
  have mem (z) : z ∈ p ↔ ∃ q ∈ G, z ∈ q := by
    unfold p
    rw [mem_sUnion]
    exact exists_congr fun _ ↦ and_congr (mem_genericSet hG.subset) Iff.rfl
  have hc (q) (hq : q ∈ G) := (mem_pool.mp (hG.subset hq)).2
  have hsub (q) (hq : q ∈ G) : q ⊆ p := fun z hz ↦ (mem z).mpr ⟨q, hq, hz⟩
  have hu : IsFunction p := by
    refine ⟨fun z hz ↦ ?_, fun a x y h₁ h₂ ↦ ?_⟩
    · obtain ⟨q, hq, hz⟩ := (mem z).mp hz
      exact (hc q hq).1.1 z hz
    obtain ⟨q, hq, hx⟩ := (mem _).mp h₁
    obtain ⟨r, hr, hy⟩ := (mem _).mp h₂
    obtain ⟨s, hs, hsq, hsr⟩ := hG.toIsFilter.compat hq hr
    exact (mem_pool.mp hs).2.1.2 a x y ((le_iff.mp hsq).2.2 hx) ((le_iff.mp hsr).2.2 hy)
  refine ⟨p, hpm, hu, ?_, fun δ hδ ↦ ?_⟩
  · apply ZFSet.ext
    intro z
    constructor
    · intro hz
      obtain ⟨w, hw⟩ := mem_dom.mp hz
      obtain ⟨q, hq, h⟩ := (mem _).mp hw
      exact height_ord.subset_of_mem (hc q hq).mem_dom (mem_dom.mpr ⟨w, h⟩)
    intro hz
    obtain ⟨q, hq, h⟩ := covers hG hz
    exact finSeqs_subset_dom_of_subset (hsub q hq) h
  obtain ⟨q, hq, h⟩ := covers hG hδ
  exact ((hc q hq).2.2 δ h).extend (hc q hq).1 hu (hsub q hq) (hc q hq).dom_ord h

end TopologyByExample.Forcing.Narrow
