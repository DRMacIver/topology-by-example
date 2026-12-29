/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TraceAut.Filtration
public import TopologyByExample.Forcing.TraceAut.Successor
import TopologyByExample.Forcing.QSetIteration.Hit
import TopologyByExample.Forcing.SouslinFree.Ground
import TopologyByExample.Forcing.TraceAut.AllCuts
import TopologyByExample.Forcing.TraceAut.StageReals

/-!
# A filtration from a finite support iteration

Starting under CH, all proper initial segments of the iteration still
satisfy CH. The sets of reals of the initial segments increase to the
final powerset, continuously at limits of uncountable cofinality.
The stage hypotheses give countable bases for the cuts on each of the
intermediate algebras.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TraceAut

open TransitiveModel Book

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}

private theorem bounded_of_not_cofinal {V : Set ZFSet.{u}}
    (hm : M.carrier ⊆ V) {δ : ZFSet.{u}} (hl : IsLimitOrdinal δ)
    (h : ¬ ∃ I ∈ V, IsCountableIn V I ∧ I ⊆ δ ∧ ∀ β ∈ δ, ∃ γ ∈ I, β ∈ γ)
    (I) (hi : I ∈ M.carrier) (hc : IsCountableIn M.carrier I) (hs : I ⊆ δ) :
    ∃ β ∈ δ, I ⊆ β := by
  by_contra! hn
  refine h ⟨I, hm hi, HasInjectionIn.in_larger_model hc hm, hs, fun β hb ↦ ?_⟩
  by_contra! hno
  refine hn _ (hl.2.2 _ hb) fun γ hg ↦ ?_
  rcases (hl.1.mem (hs hg)).mem_trichotomous (hl.1.mem hb) with he | rfl | he
  exacts [ZFSet.mem_insert_of_mem _ he, ZFSet.mem_insert _ _, (hno γ hg he).elim]

local notation "κ" => aleph2In M.carrier

/-- A filtration by small intermediate algebras with countably generated cuts. -/
theorem filtration_of_fs (hCH : CHIn M.carrier) (hG : IsGeneric (B.poset B.index_top) G)
    (hf : TraceSteps B) : ∃ T, Filtration (M.extend _ hG).carrier T := by
  have hm : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hκ := ccc_aleph2In_eq M _ (B.hasCCC B.index_top) hG
  have hK {α} (ha : α ∈ κ) := res_generic B.index_top (B.index_lt ha)
    (B.subset_of_mem B.index_top ha) hG
  obtain ⟨T, ht, htf, he⟩ := exists_stage_reals hG
  have hr {α} (ha : α ∈ κ) := he _ ha (hK ha)
  refine ⟨T, ht, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rwa [hκ]
  · rw [hκ]
    intro α ha
    rw [hr ha]
    exact zero_mem
  · rw [hκ]
    intro α ha
    rw [hr ha]
    exact fun _ h ↦ compl_mem h
  · rw [hκ]
    intro α ha
    rw [hr ha]
    exact fun _ h _ h' ↦ join_mem h h'
  · rw [hκ, B.aleph1_stage B.index_top hG]
    intro α ha
    have h := B.chIn_stage hCH ha (hK ha)
    unfold CHIn at h
    rw [B.aleph1_stage _ (hK ha)] at h
    rw [hr ha]
    exact h.in_larger_model (extend_mono B.index_top _ (B.subset_of_mem B.index_top ha)
      hG (hK ha))
  · rw [hκ]
    intro α ha β hb hab
    rw [hr ha, hr hb]
    exact subsets_mono (stage_mono (B.index_lt hb) (B.index_lt ha)
      (B.subset_of_mem (B.index_lt hb) hab) (hK hb) (hK ha))
  · rw [hκ]
    intro a ha
    obtain ⟨haV, hs⟩ := mem_subsets.mp ha
    have hl := isLimitOrdinal_aleph2In (M := M.carrier)
    obtain ⟨α, hα, hA, ham⟩ := no_new_limit B.index_top hl.2.1 hl.2.2
      aleph1In_mem omega_subset_aleph1In
      (fun _ hi hc hs ↦ exists_bound_of_hasInjectionIn_aleph1_aleph2 hi hs hc) hG
      omega_mem (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In) haV hs
    exact ⟨_, hα, (hr hα).symm ▸ mem_subsets.mpr ⟨ham, hs⟩⟩
  · rw [hκ]
    intro δ hd hl hc x hx
    rw [hr hd] at hx
    obtain ⟨hxm, hs⟩ := mem_subsets.mp hx
    obtain ⟨β, hb, hJ, hy⟩ := no_new_limit (B.index_lt hd) hl.2.1 hl.2.2
      omega_mem subset_rfl (bounded_of_not_cofinal hm hl hc) (hK hd)
      omega_mem isCountableIn_omega hxm hs
    have hβ := B.index_subset (B.index_lt hd) hb
    have heq := res_res (B.index_lt hd) (B.index_lt hβ) (B.subset_of_mem (B.index_lt hd) hb)
      (G := G)
    suffices aux : ∀ J, ∀ hj : IsGeneric (B.poset (B.index_lt hβ)) J,
        J = B.res G β → x ∈ (M.extend _ hj).carrier → x ∈ apply T β from
      ⟨β, hb, aux _ hJ heq hy⟩
    intro J hj hj' hxm'
    subst J
    rw [he _ hβ hj]
    exact mem_subsets.mpr ⟨hxm', hs⟩
  · rw [hκ]
    intro α ha
    rw [hr ha]
    exact cuts_of_steps hf (B.index_lt ha) (hK ha) κ (B.index_subset (B.index_lt ha))
      B.index_top G hG rfl (Set.Subset.rfl)

end TopologyByExample.Forcing.TraceAut
