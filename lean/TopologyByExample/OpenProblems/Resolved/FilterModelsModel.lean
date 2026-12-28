/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FilterModelsSentence
import TopologyByExample.OpenProblems.Resolved.FilterModelsCatch
import TopologyByExample.OpenProblems.Resolved.FilterModelsFamily
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.FilterMiller.SouslinFree.PPoints
import TopologyByExample.Forcing.PPoint.CH
import TopologyByExample.Forcing.PartitionForcing.Avoid
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers

/-!
# A model with a small ultrafilter base and no small maximal almost disjoint family

Over a model of the continuum hypothesis, iterate the forcing with big families and promises
`ω₂` times with countable support. Each P-point of the ground model still generates an
ultrafilter, so there is an ultrafilter with a base of size `ℵ₁`. An almost disjoint family of
size `ℵ₁` belongs to an intermediate model. If it is uncountable, it is the promise of a
condition, and the generic set of a later stage is almost disjoint from all of its members. This
is a theorem of O. Guzmán and D. Kalajdzievski, *The ultrafilter and almost disjointness
numbers*.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.AlmostDisjointness

open Forcing Forcing.FilterMiller Forcing.TransitiveModel Forcing.PartitionForcing
  Forcing.ProperIteration

variable {M : CTM.{u}} {G : Set ZFSet.{u}}

private theorem allPic_iter : AllPic (iter M) := fun γ hγ K hK ↦
  supplies_isPicIn M aleph2In_mem isOrdinal_aleph2In γ hγ _ rfl _
    (csIterStageQ_QP _ hγ) (csIterStageQ_Qle _ hγ) (csIterStageQ_Qone _ hγ) K hK

private theorem preserves_iter (γ) (hγ : γ ∈ aleph2In M.carrier) (K)
    (hK : IsGeneric (csIterPoset M (iter M) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    PreservesPPoints (M.extend _ hK) ((csIterStageQ M (iter M) hγ).eval hK) :=
  supplies_preservesPPoints M aleph2In_mem isOrdinal_aleph2In γ hγ _ rfl _
    (csIterStageQ_QP _ hγ) (csIterStageQ_Qle _ hγ) (csIterStageQ_Qone _ hγ) K hK

/-- P-points of the ground model give a small base in the last model. -/
private theorem smallBase_iter (hCH : CHIn M.carrier)
    (hG : IsGeneric (csIterPoset M (iter M) (ZFSet.mem_insert _ _)) G) :
    SmallBase (M.extend _ hG).carrier := by
  obtain ⟨U, hu⟩ := exists_pPoint_of_ch hCH
  have hs := subset_genericExtension _ hG.one_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hU : U ⊆ powersetIn M.carrier ZFSet.omega :=
    fun _ h ↦ (mem_powersetIn hw).mpr ⟨hu.mem_model h, hu.subset h⟩
  obtain ⟨f, hf, hfun⟩ := hasInjectionIn_trans hu.mem (powersetIn_mem hw) aleph1In_mem
    (hasInjectionIn_of_subset hu.mem hU) hCH
  refine ⟨U, hs hu.mem, ⟨f, hs hf, ?_⟩, fun _ h ↦ hu.infinite h, fun A hA B hB ↦
    ⟨_, hu.inter hA hB, fun _ h ↦ (ZFSet.mem_inter.mp h).1, fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩,
    fun X hX hXw ↦ ?_⟩
  · rwa [ProperIteration.iter_aleph1 allPic_iter.proper (ZFSet.mem_insert _ _) hG]
  · obtain ⟨A, hA, h | h⟩ := csIter_generates allPic_iter.proper preserves_iter hu _
      (ZFSet.mem_insert _ _) G hG X hX hXw
    · exact ⟨A, hA, .inl h⟩
    · exact ⟨A, hA, .inr fun k hk hkX ↦ ZFSet.notMem_empty k (h ▸ ZFSet.mem_inter.mpr ⟨hk, hkX⟩)⟩

/-- No almost disjoint family of size `ℵ₁` in the last model is maximal. -/
private theorem noSmallFamily_iter (hCH : CHIn M.carrier)
    (hG : IsGeneric (csIterPoset M (iter M) (ZFSet.mem_insert _ _)) G) :
    NoSmallFamily (M.extend _ hG).carrier := by
  intro 𝒜 h𝒜 hj hc hi ht
  have hs := subset_genericExtension _ hG.one_mem
  have h1 := aleph1In_mem (M := M.carrier)
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hsub : ZFSet.omega ⊆ aleph1In M.carrier := omega_subset_alephNatIn 1
  rw [ProperIteration.iter_aleph1 allPic_iter.proper (ZFSet.mem_insert _ _) hG] at hj
  obtain ⟨R, hR, hRs, hcode⟩ := exists_code (W := (M.extend _ hG).carrier) (hs h1) h𝒜 hj hi
  have hZ := prod_mem h1 hw
  have hZ1 : HasInjectionIn M.carrier (ZFSet.prod (aleph1In M.carrier) ZFSet.omega.{u})
      (aleph1In M.carrier) :=
    hasInjectionIn_trans hZ (prod_mem h1 h1) h1 (hasInjectionIn_prod_map h1 hw h1 h1
      (hasInjectionIn_refl h1) (hasInjectionIn_of_subset hw hsub))
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In hsub)
  obtain ⟨α, hα, h⟩ := exists_stage_of_subset (allPic_iter.aleph2CC hCH) hG hZ hZ1 hR hRs
  have hsα := subset_genericExtension
    (csIterPoset M (iter M) (ZFSet.mem_insert_of_mem _ hα))
    (ProperIteration.generic_upTo hG hα).one_mem
  have h𝒜α := hcode (M.extend _ (ProperIteration.generic_upTo hG hα)).carrier (hsα h1)
    (h α hα fun _ h ↦ h)
  obtain ⟨X, hX, hXi, hXa⟩ := exists_real hG hα (code'_mem_conds_of_family h𝒜 hc hi ht)
    (pure'_code'.mpr ht) (code'_mem realP_top h𝒜α)
  refine ⟨st X, hX, ⟨st_subset X, fun n hn ↦ ?_⟩, fun a ha ↦ ?_⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨k, hk, hnk⟩ := hXi (n + 1)
    exact ⟨en k, en_mem_st.mpr hk, zfNat_mem_iff.mpr hnk⟩
  · obtain ⟨m, hm⟩ := hXa a ha
    refine ⟨zfNat m, zfNat_mem_omega m, fun i hia hiX ↦ ?_⟩
    obtain ⟨n, hn, rfl⟩ := mem_st.mp hiX
    exact zfNat_mem_iff.mpr (not_le.mp fun h ↦ hm n hn h hia)

/-- Some countable transitive model has a nonprincipal ultrafilter with a base of size `ℵ₁`, and
in it no uncountable almost disjoint family of size `ℵ₁` is maximal. -/
theorem exists_model : ∃ N : CTM.{0}, SmallBase N.carrier ∧ NoSmallFamily N.carrier := by
  obtain ⟨M, hCH⟩ := exists_ctm_ch_constructible.{0}
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (iter M) (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  exact ⟨M.extend _ hG, smallBase_iter hCH hG, noSmallFamily_iter hCH hG⟩

end TopologyByExample.OpenProblems.Resolved.AlmostDisjointness
