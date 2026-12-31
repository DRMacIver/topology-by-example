/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSplitting.Coupling
public import TopologyByExample.Forcing.HechlerSplitting.Twin
public import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Extending twins

In an iteration of Hechler forcing with prescribed codes, two generic filters for an earlier stage
that give the same extension can be extended to twins for each later stage, and one of them can
be chosen to contain a given condition.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Hechler

namespace Book

variable {M : CTM.{u}} {B : Book M} {C α β γ δ p : ZFSet.{u}} {G G' G'' K K' : Set ZFSet.{u}}

/-- Twins for a stage extend to twins for the next stage; one of the extensions is given. -/
theorem exists_twin_succ (h : B.IsCoded C) (hβ : β ∈ aleph2In M.carrier)
    (hG : IsGeneric (B.poset (B.index_succ hβ)) G) (hK' : IsGeneric (B.poset (B.index_lt hβ)) K')
    (he : B.ext β (B.res G β) = B.ext β K') :
    ∃ G', IsGeneric (B.poset (B.index_succ hβ)) G' ∧ B.res G' β = K' ∧
      B.Twin C β (insert β β) G G' := by
  have hi := B.index_succ hβ
  have hil := B.index_lt hβ
  have hK := res_generic hi hil (subset_insert_self β) hG
  have := ext_model hil hK
  obtain ⟨e, -, hc⟩ := h.copy' hβ hK rfl
  obtain ⟨e', -, hc'⟩ := h.copy' hβ hK' he.symm
  have hg := coord_isGenericSet hβ (h.good β hβ) hG
  have hO := subset_ext hil hK aleph1In_mem
  have hR := rel_mem_ext hβ hK
  have hR' := rel_mem_ext hβ hK'
  rw [← he] at hR'
  have hL := isLink_sameLink hc hc'
  have hLN := sameLink_mem hO (subset_ext hil hK (ran_mem h.mem)) hR hR'
  have hg' := hL.isGenericSet_move hc.pre hc'.pre hO hR' hLN hg
  have hg'' := hg'
  rw [he] at hg''
  obtain ⟨G', hG', hres, hco⟩ := exists_combine hβ (h.good β hβ) hK' hg''
  refine ⟨G', hG', hres, twin_of_same h hi (subset_insert_self β) hil hG hG' (by rwa [hres])
    (fun δ hδ hs ↦ ?_) fun β' hβ' hs ↦ ?_⟩
  · obtain rfl : β = δ := by
      rcases ZFSet.mem_insert_iff.mp hδ with rfl | hδ
      exacts [rfl, (ZFSet.mem_irrefl _ (hs hδ)).elim]
    rwa [hres]
  · obtain rfl : β = β' := by
      rcases ZFSet.mem_insert_iff.mp hβ' with rfl | hδ
      exacts [rfl, (ZFSet.mem_irrefl _ (hs hδ)).elim]
    intro ξ hξ ξ' hξ' hsame
    rw [hres] at hsame
    rw [hco]
    exact (hL.mem_move hc'.pre hg (mem_sameLink.mpr ⟨hξ, hξ', hsame⟩)).symm

/-- The code-preserving maps of Hechler orders synchronise an iteration. -/
theorem IsCoded.coupling (h : B.IsCoded C) (hγ : B.Index γ) :
    B.Coupling γ (B.Twin C γ) (fun _ p q ↦ p = ∅ ∨ q = ∅) where
  single _ _ _ _ := ⟨.inr rfl, .inl rfl⟩
  narrow _ β _ _ _ p q h := by
    have h0 := restrict_empty_left β
    rcases h with rfl | rfl
    exacts [.inl h0, .inr h0]
  step β hβ hs G H hg hh ht p hp q hq ha hpg hqh := by
    have hi := B.index_lt hβ
    have hj := B.index_succ hβ
    have hstep {G H p} (hg : IsGeneric (B.poset hi) G) (hh : IsGeneric (B.poset hi) H)
        (ht : B.Twin C γ β G H) (hp : p ∈ fsDomain M.carrier (insert β β))
        (hpg : restrict p β ∈ G) :
        ∃ L R, IsGeneric (B.poset hj) L ∧ IsGeneric (B.poset hj) R ∧
          B.res L β = G ∧ B.res R β = H ∧ p ∈ L ∧ B.Twin C γ (insert β β) L R := by
      obtain ⟨L, hl, hpL, he⟩ := exists_extend hj hi (subset_insert_self β) hg hp hpg
      have eq := ht.ext_eq β (ZFSet.mem_insert _ _) hs
      rw [res_self hi hg, res_self hi hh, ← he] at eq
      obtain ⟨R, hr, he', ht'⟩ := exists_twin_succ h hβ hl hh eq
      exact ⟨L, R, hl, hr, he, he', hpL, Twin.glue hj hi (subset_insert_self β) hl hr
        (by rwa [he, he']) ht'⟩
    rcases ha with rfl | rfl
    · obtain ⟨R, L, hr, hl, e, e', hqR, t⟩ := hstep hh hg ht.symm hq hqh
      exact ⟨L, R, hl, hr, e', e, hl.one_mem, hqR, t.symm⟩
    obtain ⟨L, R, hl, hr, e, e', hpL, t⟩ := hstep hg hh ht hp hpg
    exact ⟨L, R, hl, hr, e, e', hpL, hr.one_mem, t⟩
  limit α hα hex hlim G H hg hh ht := by
    obtain ⟨ε, hε, hγε⟩ := hex
    have ho := B.index_ordinal hα
    have hγα := hγε.trans (B.subset_of_mem hα hε)
    have h1 (δ) (hδ : δ ∈ α) (hγδ : γ ⊆ δ) :
        B.ext δ (B.res G δ) = B.ext δ (B.res H δ) := by
      obtain ⟨ρ, hρ, hs, ht⟩ := ht _ (hlim _ hδ)
      have hm := hs (ZFSet.mem_insert _ _)
      have h' := ht.ext_eq δ (ZFSet.mem_insert_of_mem _ hm) hγδ
      have hr := B.index_of_mem hα hρ
      have heq {G} := res_res (G := G) hr (B.index_of_mem hα hδ) (B.subset_of_mem hr hm)
      rwa [heq, heq] at h'
    have hm : γ ∈ α := by
      rcases ((B.index_ordinal hγ).subset_iff_eq_or_mem (ho.mem hε)).mp hγε with rfl | h'
      exacts [hε, ho.isTransitive _ hε h']
    refine twin_of_same h hα hγα hγ hg hh (h1 _ hm (fun _ h ↦ h)) h1 fun β hβ hs ↦ ?_
    obtain ⟨ρ, hρ, hsub, ht⟩ := ht _ (hlim _ hβ)
    have hm := hsub (ZFSet.mem_insert _ _)
    exact (sameAt_res hα (B.index_of_mem hα hρ) (B.subset_of_mem hα hρ) hg hh hm).mp
      (ht.same _ hm hs)

/-- Extend generics with equal initial extensions to twins through a prescribed condition. -/
theorem exists_twin (h : B.IsCoded C) (hα : B.Index α) (hγ : B.Index γ)
    (hs : γ ⊆ α) (hK : IsGeneric (B.poset hγ) K) (hK' : IsGeneric (B.poset hγ) K')
    (he : B.ext γ K = B.ext γ K') (hp : p ∈ fsDomain M.carrier α) (hpK : restrict p γ ∈ K) :
    ∃ G G', IsGeneric (B.poset hα) G ∧ IsGeneric (B.poset hα) G' ∧ B.res G γ = K ∧
      B.res G' γ = K' ∧ p ∈ G ∧ B.Twin C γ α G G' := by
  have ht : B.Twin C γ γ K K' := by
    refine ⟨fun δ hδ hγδ ↦ ?_, fun β hβ hs ↦ (ZFSet.mem_irrefl _ (hs hβ)).elim⟩
    rcases ZFSet.mem_insert_iff.mp hδ with rfl | h'
    · rwa [res_self hγ hK, res_self hγ hK']
    exact (ZFSet.mem_irrefl _ (hγδ h')).elim
  have h0 := empty_mem_fsDomain (B.index_mem hα)
  obtain ⟨L, R, hl, hr, e, e', hpL, -, t⟩ := (h.coupling hγ).extend hα hγ
    (fun _ h ↦ h) hs hK hK' ht hp h0 (.inr rfl) hpK
    (by rw [restrict_empty_left]; exact hK'.one_mem)
  exact ⟨L, R, hl, hr, e, e', hpL, t⟩

assert_standard_axioms exists_twin

end Book

end TopologyByExample.Forcing
