/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TraceAut.Cofinal
public import TopologyByExample.Forcing.TraceAut.PrefixRead
import TopologyByExample.Forcing.Cardinals.Finite
import TopologyByExample.Forcing.TraceAut.Approximate
import TopologyByExample.Forcing.TraceAut.TraceCut

/-!
# Combining cuts at a limit of countable cofinality

Every condition has bounded support. Read one table on countably many
initial segments and combine the bases for the resulting countably many
cuts. This construction takes place inside the final model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TraceAut

open TransitiveModel

variable {M : CTM.{u}} {B : Book M} {α γ I : ZFSet.{u}} {G : Set ZFSet.{u}}

private theorem supported (hα : B.Index α) (h0 : α ≠ ∅)
    (hlim : ∀ β ∈ α, insert β β ∈ α) (hγ : γ ∈ α)
    (hi : I ⊆ α) (hcof : ∀ δ ∈ α, ¬ I ⊆ δ)
    {u : ZFSet.{u}} (hu : u ∈ (B.poset hα).P) :
    ∃ β ∈ I, γ ⊆ β ∧ u ∈ fsDomain M.carrier β := by
  have ho := B.index_ordinal hα
  obtain ⟨-, hs, -, hf⟩ := (mem_fsDomain (B.index_mem hα)).mp hu
  obtain ⟨δ, hδ, hd⟩ := exists_bound_finite_subset_limit ho h0 hlim (fun x hx ↦ by
    obtain ⟨y, hy⟩ := mem_dom.mp hx
    exact (ZFSet.pair_mem_prod.mp (hs hy)).1) hf
  obtain ⟨η, hη, hγη, hδη⟩ : ∃ η ∈ α, γ ⊆ η ∧ δ ⊆ η := by
    rcases (ho.mem hγ).mem_trichotomous (ho.mem hδ) with h | rfl | h
    exacts [⟨δ, hδ, (ho.mem hδ).isTransitive _ h, subset_rfl⟩, ⟨γ, hγ, subset_rfl, subset_rfl⟩,
      ⟨γ, hγ, subset_rfl, (ho.mem hγ).isTransitive _ h⟩]
  obtain ⟨β, hb, hβη⟩ : ∃ β ∈ I, β ∉ η := by
    by_contra! h
    exact hcof η hη h
  have hηβ : η ⊆ β := by
    rcases (ho.mem hη).mem_trichotomous (ho.mem (hi hb)) with h | rfl | h
    exacts [(ho.mem (hi hb)).isTransitive _ h, subset_rfl, (hβη h).elim]
  exact ⟨_, hb, fun _ h ↦ hηβ (hγη h), (mem_fsDomain_iff_dom_subset
    (B.index_mem (B.index_of_mem hα (hi hb))) (B.index_mem hα)
      (B.subset_of_mem hα (hi hb))).mpr ⟨hu, fun _ h ↦ hηβ (hδη (hd h))⟩⟩

/-- Countable cofinality step of the induction for countably generated cuts. -/
theorem cuts_countable_limit {V : Set ZFSet.{u}} [TransitiveModel V]
    (hα : B.Index α) (h0 : α ≠ ∅) (hlim : ∀ β ∈ α, insert β β ∈ α) (hγ : γ ∈ α)
    (hi : I ∈ M.carrier) (hic : IsCountableIn M.carrier I) (his : I ⊆ α)
    (hcof : ∀ δ ∈ α, ¬ I ⊆ δ) (hG : IsGeneric (B.poset hα) G)
    (hK : IsGeneric (B.poset (B.index_of_mem hα hγ)) (B.res G γ))
    (hv : (M.extend _ hG).carrier ⊆ V)
    (ih : ∀ β, ∀ hβ : β ∈ α, γ ⊆ β →
      ∀ hJ : IsGeneric (B.poset (B.index_of_mem hα hβ)) (B.res G β),
        Cuts V (subsets (M.extend _ hK).carrier) (subsets (M.extend _ hJ).carrier)) :
    Cuts V (subsets (M.extend _ hK).carrier) (subsets (M.extend _ hG).carrier) := by
  have hmv : M.carrier ⊆ V := Set.Subset.trans (subset_genericExtension _ hG.one_mem) hv
  have hkv : (M.extend _ hK).carrier ⊆ V := Set.Subset.trans
    ((fsFrame M.carrier).extension_res_subset B.mem B.func hα _ hG hK) hv
  intro x hx
  obtain ⟨D, hd, hdx, hco⟩ := exists_approximations hα _ (B.subset_of_mem hα hγ) hG hK hx
  let P (β a : ZFSet.{u}) := γ ⊆ β ∧ ∃ y ∈ subsets V,
    PrefixRead (genericSet (B.poset hα) G) D β y ∧ AlmostSubset a y
  have hp : Definable2 V P := by
    have := hmv (B.index_mem (B.index_of_mem hα hγ))
    have := hmv hd
    have := hv (genericSet_mem_genericExtension _ hG.toIsFilter)
    have := subsets_mem (V := V)
    unfold P PrefixRead
    zfdef [definable2_almostSubset (M := V)]
  have hiv : IsCountableIn V I := by
    obtain ⟨e, he, hf⟩ := hic
    exact ⟨e, hmv he, hf⟩
  refine basis_cover (hkv subsets_mem) (subsets_mono hv hx) (hmv hi) hiv hp ?_ ?_
  · intro β hb
    by_cases hs : γ ⊆ β
    · have hβ := B.index_of_mem hα (his hb)
      have hβα := B.subset_of_mem hα (his hb)
      have hJ := Book.res_generic hα hβ hβα hG
      obtain ⟨C, hc, hcs, hcc, hcy, hca⟩ := ih β (his hb) hs hJ _ (mem_subsets_read hJ hd)
      refine ⟨C, hc, hcs, hcc, fun c h ↦ (hcy c h).trans
        (.of_subset (hdx β hβ hβα)) (mem_subsets.mp (hcs h)).2, ?_⟩
      rintro a ha ⟨-, y, hy, he, hay⟩
      rw [← (prefixRead_iff hα hβ hβα hG hJ (mem_subsets.mp hy).2).mp he] at hay
      exact hca a ha hay
    exact ⟨_, empty_mem _, ZFSet.empty_subset _, isCountableIn_empty,
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ _ h ↦ (hs h.1).elim⟩
  intro a ha hax
  obtain ⟨u, hu, hcap⟩ := hco _ ha hax
  obtain ⟨β, hb, hs, huβ⟩ := supported hα h0 hlim hγ his hcof (hG.subset hu)
  have hβ := B.index_of_mem hα (his hb)
  have hβα := B.subset_of_mem hα (his hb)
  have hJ := Book.res_generic hα hβ hβα hG
  have hjv : (M.extend _ hJ).carrier ⊆ V := Set.Subset.trans
    ((fsFrame M.carrier).extension_res_subset B.mem B.func hα hβ hG hJ) hv
  exact ⟨β, hb, hs, _, subsets_mono hjv (mem_subsets_read hJ hd),
    (prefixRead_iff hα hβ hβα hG hJ ZFSet.sep_subset).mpr rfl, hcap β hβ hs hβα huβ⟩

end TopologyByExample.Forcing.TraceAut
