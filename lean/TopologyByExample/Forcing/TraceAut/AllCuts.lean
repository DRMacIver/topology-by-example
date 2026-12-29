/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TraceAut.Successor
import TopologyByExample.Forcing.QSetIteration.Hit
import TopologyByExample.Forcing.QSetIteration.Preserve
import TopologyByExample.Forcing.TraceAut.CountableLimit

/-!
# Countably generated cuts throughout the iteration

Induct above a fixed starting stage. Pass through successors by
transitivity of countable generation. At a limit use either a bounded
support for the new real or a countable cofinal family of initial
segments.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TraceAut

open TransitiveModel Book

variable {M : CTM.{u}} {B : Book M} {γ : ZFSet.{u}} {K : Set ZFSet.{u}}

/-- The algebra of all subsets of the integers from a fixed stage has countably
generated cuts in every later stage. -/
theorem cuts_of_steps {V : Set ZFSet.{u}} [TransitiveModel V] (hf : TraceSteps B)
    (hγ : B.Index γ) (hK : IsGeneric (B.poset hγ) K) (α : ZFSet.{u}) :
    γ ⊆ α → ∀ hα : B.Index α, ∀ G, ∀ hG : IsGeneric (B.poset hα) G, B.res G γ = K →
    (M.extend _ hG).carrier ⊆ V →
      Cuts V (subsets (M.extend _ hK).carrier) (subsets (M.extend _ hG).carrier) := by
  induction α using ZFSet.inductionOn with | _ α ih
  intro hs hα G hG he hv
  by_cases heq : γ = α
  · subst heq
    obtain rfl : G = K := (res_self hα hG).symm.trans he
    exact Cuts.refl (subsets_mono hv)
  have ho := B.index_ordinal hα
  have ha : γ ∈ α := by
    rcases (B.index_ordinal hγ).mem_trichotomous ho with h | h | h
    exacts [h, (heq h).elim, (ZFSet.mem_irrefl _ (hs h)).elim]
  subst K
  have ih' (β) (hβ : β ∈ α) (hs : γ ⊆ β)
      (hJ : IsGeneric (B.poset (B.index_of_mem hα hβ)) (B.res G β)) :
      Cuts V (subsets (M.extend _ hK).carrier) (subsets (M.extend _ hJ).carrier) :=
    ih β hβ hs _ _ hJ (res_res (B.index_of_mem hα hβ) hγ hs)
      (Set.Subset.trans (extend_mono hα _ (B.subset_of_mem hα hβ) hG hJ) hv)
  rcases B.index_cases hα with rfl | ⟨β, hβ, rfl⟩ | ⟨h0, hlim⟩
  · exact (ZFSet.notMem_empty _ ha).elim
  · have hγβ : γ ⊆ β := by
      rcases ZFSet.mem_insert_iff.mp ha with rfl | h
      exacts [subset_rfl, (B.index_ordinal (B.index_lt hβ)).isTransitive _ h]
    have hβα : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
    have hJ := res_generic hα (B.index_lt hβ) hβα hG
    have hjg := extend_mono hα (B.index_lt hβ) hβα hG hJ
    have hkj := stage_mono (B.index_lt hβ) hγ hγβ hJ hK
    exact (ih' β (ZFSet.mem_insert _ _) hγβ hJ).trans (cuts_succ hf hβ hG hJ hv)
      (hv (hjg (hkj subsets_mem))) (subsets_mono hkj) (subsets_mono (Set.Subset.trans hjg hv))
      (subsets_mono hv)
  · by_cases hno : ∀ I ∈ M.carrier, IsCountableIn M.carrier I → I ⊆ α →
        ∃ δ ∈ α, I ⊆ δ
    · intro x hx
      obtain ⟨hxM, hxω⟩ := mem_subsets.mp hx
      obtain ⟨β, hβ, hJ, hb⟩ := no_new_limit hα h0 hlim omega_mem subset_rfl hno hG
        omega_mem isCountableIn_omega hxM hxω
      rcases (ho.mem ha).mem_trichotomous (ho.mem hβ) with h | rfl | h
      · exact ih' β hβ ((ho.mem hβ).isTransitive _ h) hJ x (mem_subsets.mpr ⟨hb, hxω⟩)
      · exact ih' γ ha subset_rfl hK x (mem_subsets.mpr ⟨hb, hxω⟩)
      · exact ih' γ ha subset_rfl hK x (mem_subsets.mpr
          ⟨stage_mono hγ _ ((ho.mem ha).isTransitive _ h) hK hJ hb, hxω⟩)
    push Not at hno
    obtain ⟨I, hi, hic, his, hcof⟩ := hno
    exact cuts_countable_limit hα h0 hlim ha hi hic his hcof hG hK hv ih'

end TopologyByExample.Forcing.TraceAut
