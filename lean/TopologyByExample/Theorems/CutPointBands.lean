/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiHClosedCutPoints
import TopologyByExample.Theorems.SparseTwin083
import all TopologyByExample.Theorems.LeafBundle025

/-!
# Cofinal disjoint open sets in cut-point spaces

Take a maximal family of disjoint open bands along the chain of closed
sides of cuts. It has members arbitrarily far along the chain. One can
mark each band with a closed nonisolated point by taking a boundary
point of an intermediate closed side.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.CutPointSpace

open ForbiddenTriples

variable {X : Type*} [TopologicalSpace X] [CutPointSpace X]

/-- A chain of nonempty closed sets with empty intersection and a disjoint
family of marked open sets. Each open set misses some member of the chain,
and each member of the chain contains one of the open sets. -/
theorem marked_bands :
    ∃ c M : Set (Set X), IsChain (· ⊆ ·) c ∧ c.Nonempty ∧ (∀ F ∈ c, IsClosed F) ∧
      ⋂₀ c = ∅ ∧ M.PairwiseDisjoint id ∧
      (∀ U ∈ M, IsOpen U ∧ (∃ F ∈ c, Disjoint U F) ∧
        ∃ x ∈ U, IsClosed ({x} : Set X) ∧ ¬ IsOpen ({x} : Set X)) ∧
      ∀ F ∈ c, ∃ U ∈ M, U ⊆ F := by
  classical
  obtain ⟨c, hc, hn, hf, hi, he⟩ := cutPointSpace_chain (X := X)
  have smaller (F : Set X) (hF : F ∈ c) : ∃ G ∈ c, G ⊂ F := by
    obtain ⟨x, hx⟩ := (hf _ hF).2
    have hm : x ∉ ⋂₀ c := he ▸ notMem_empty _
    rw [mem_sInter] at hm
    push Not at hm
    obtain ⟨G, hg, hxg⟩ := hm
    have hns : ¬ F ⊆ G := fun hs ↦ hxg (hs (interior_subset hx))
    exact ⟨G, hg, (hc.total hg hF).resolve_right hns, hns⟩
  let good := {U : Set X | (∃ F ∈ c, ∃ G ∈ c, U = interior F \ G) ∧
    ∃ x ∈ U, IsClosed ({x} : Set X) ∧ ¬ IsOpen ({x} : Set X)}
  have band (F : Set X) (hF : F ∈ c) : ∃ U ∈ good, U ⊆ F := by
    obtain ⟨H, hh, hhf⟩ := smaller F hF
    obtain ⟨G, hg, hgh⟩ := smaller H hh
    have ho : ¬ IsOpen H := by
      intro hopen
      have hall := IsClopen.eq_univ ⟨(hf H hh).1, hopen⟩
        ((hf H hh).2.mono interior_subset)
      exact hhf.2 (hall.symm ▸ subset_univ F)
    have hn : ¬ H ⊆ interior H := fun h ↦
      ho (interior_eq_iff_isOpen.mp (Subset.antisymm interior_subset h))
    obtain ⟨x, hx, hxi⟩ := not_subset.mp hn
    have hno : ¬ IsOpen ({x} : Set X) := fun h ↦
      hxi (interior_maximal (singleton_subset_iff.mpr hx) h rfl)
    have hcl := (isClosed_or_isOpen_of_cut (cut x)).resolve_right hno
    exact ⟨interior F \ G, ⟨⟨F, hF, G, hg, rfl⟩, x, ⟨hi H hh F hF hhf hx,
      fun hm ↦ hxi (hi G hg H hh hgh hm)⟩, hcl, hno⟩, sdiff_subset.trans interior_subset⟩
  obtain ⟨M, hm, hd, hmax⟩ := exists_maximal_disjoint_subfamily good
  have bounded (U : Set X) (hu : U ∈ M) : IsOpen U ∧ ∃ F ∈ c, Disjoint U F := by
    obtain ⟨A, -, B, hb, rfl⟩ := (hm hu).1
    exact ⟨isOpen_interior.sdiff (hf B hb).1, B, hb, disjoint_sdiff_left⟩
  refine ⟨c, M, hc, hn, fun F hF ↦ (hf F hF).1, he, hd,
    fun U hu ↦ ⟨(bounded U hu).1, (bounded U hu).2, (hm hu).2⟩, fun F hF ↦ ?_⟩
  by_contra! hnone
  obtain ⟨G, hg, hgf⟩ := smaller F hF
  obtain ⟨z, hzf, hzg⟩ := exists_of_ssubset hgf
  have crosses (U : Set X) (hu : U ∈ M) (hint : (U ∩ G).Nonempty) : z ∈ U := by
    have hnf := hnone U hu
    obtain ⟨A, ha, B, hb, rfl⟩ := (hm hu).1
    have hfa : F ⊂ A := by
      have hna : ¬ A ⊆ F := fun h ↦ hnf ((sdiff_subset.trans interior_subset).trans h)
      exact ⟨(hc.total hF ha).resolve_right hna, hna⟩
    obtain ⟨y, hy, hyg⟩ := hint
    have hbg := (hc.total hb hg).resolve_right fun h ↦ hy.2 (h hyg)
    exact ⟨hi F hF A ha hfa hzf, fun hz ↦ hzg (hbg hz)⟩
  obtain ⟨K, hk, hkg, hmiss⟩ : ∃ K ∈ c, K ⊆ G ∧ ∀ U ∈ M, z ∈ U → Disjoint U K := by
    by_cases hmz : ∃ V ∈ M, z ∈ V
    · obtain ⟨V, hv, hzv⟩ := hmz
      obtain ⟨L, hl, hvl⟩ := (bounded V hv).2
      have hsame (U : Set X) (hu : U ∈ M) (hzu : z ∈ U) : U = V :=
        by_contra fun h ↦ disjoint_left.mp (hd hu hv h) hzu hzv
      rcases hc.total hl hg with h | h
      · exact ⟨L, hl, h, fun U hu hz ↦ (hsame U hu hz).symm ▸ hvl⟩
      exact ⟨G, hg, Subset.rfl, fun U hu hz ↦
        (hsame U hu hz).symm ▸ hvl.mono_right h⟩
    exact ⟨G, hg, Subset.rfl, fun U hu hz ↦ (hmz ⟨U, hu, hz⟩).elim⟩
  obtain ⟨V, hv, hvk⟩ := band K hk
  have hmV : V ∈ M := hmax V hv fun U hu ↦ disjoint_left.mpr fun y hyv hyu ↦
    disjoint_left.mp (hmiss U hu (crosses U hu ⟨y, hyu, hkg (hvk hyv)⟩)) hyu (hvk hyv)
  exact hnone V hmV ((hvk.trans hkg).trans hgf.1)

end TopologyByExample.CutPointSpace
