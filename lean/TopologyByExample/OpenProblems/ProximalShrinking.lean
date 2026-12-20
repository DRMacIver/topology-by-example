/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.Refinements

/-!
# The separation hypothesis in the proximal shrinking question

In a proximal space one can play the game on representatives of the
indistinguishability classes and project limits to the quotient. Every
open set is saturated, so a shrinking in the quotient pulls back to a
shrinking of the original cover. This identifies the implication over
all spaces with the Hausdorff question TBE-OP-2251.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology Function Filter SeparationQuotient

namespace TopologyByExample.OpenProblems

open QagtPartQ2

variable {X : Type} [TopologicalSpace X]

private theorem proximal_quotient (h : ProximalSpace X) :
    IsProximalSpace (SeparationQuotient X) := by
  have := ProximalSpace.completelyRegular (X := X)
  let s : SeparationQuotient X → X := surjInv surjective_mk
  have hs : mk ∘ s = id := funext (surjInv_eq surjective_mk)
  have hc : Continuous s := isInducing_mk.continuous_iff.mpr (by rw [hs]; exact continuous_id)
  have hi : IsInducing s := .of_comp hc continuous_mk (by rw [hs]; exact .id)
  obtain ⟨u, hu, D, hd, hw⟩ := h.out
  have ht := (congrArg (TopologicalSpace.induced s) hu).trans hi.eq_induced.symm
  refine ⟨u.comap s, ht, ?_, fun n t ↦ Prod.map s s ⁻¹' D n (s ∘ t),
    fun n t ↦ preimage_mem_comap (hd _ _), ?_⟩
  · change @T2Space _ (TopologicalSpace.induced s u.toTopologicalSpace)
    rw [ht]
    infer_instance
  intro x hx
  rcases (⋂ n, {z | (s (x n), s z) ∈ D n (s ∘ past x n)}).eq_empty_or_nonempty with he | ⟨z, hz⟩
  · exact Or.inl he
  obtain ⟨y, hy⟩ := hw (s ∘ x) hx (s z) (mem_iInter.mp hz)
  refine Or.inr ⟨mk y, ?_⟩
  have hm := (continuous_mk.tendsto y).comp hy
  rw [← Function.comp_assoc, hs, id_comp] at hm
  change Tendsto x atTop (@nhds _ (TopologicalSpace.induced s u.toTopologicalSpace) (mk y))
  rwa [ht]

private theorem shrink_of_quotient (h : IsShrinkingSpace (SeparationQuotient X)) :
    ShrinkingSpace X := by
  classical
  constructor
  intro U ho hu
  let A (i : U) := mk '' i.val
  obtain ⟨V, hv, hvu⟩ := h U A (fun i ↦ isOpenMap_mk _ (ho _ i.property)) (by
    apply eq_univ_of_forall
    intro z
    obtain ⟨x, rfl⟩ := surjective_mk z
    obtain ⟨u, hU, hx⟩ := Refinements.member hu x
    exact mem_iUnion.mpr ⟨⟨u, hU⟩, mem_image_of_mem mk hx⟩)
  refine ⟨fun u ↦ if hU : u ∈ U then mk ⁻¹' V ⟨u, hU⟩ else ∅, ?_, ?_⟩
  · intro u hU
    simp only [dite_eq_left hU]
    refine ⟨(hv _).1.preimage continuous_mk, fun x hx ↦ ?_⟩
    obtain ⟨y, hy, hyx⟩ := (hv ⟨u, hU⟩).2 (continuous_mk.closure_preimage_subset _ hx)
    exact ((mk_eq_mk.mp hyx).mem_open_iff (ho u hU)).mp hy
  · intro x
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hvu.symm ▸ mem_univ (mk x) : mk x ∈ ⋃ i, V i)
    exact ⟨i.val, i.property, by simp only [dite_eq_left i.property]; exact hi⟩

/-- Nyikos's question with separated uniformities is equivalent to the
unrestricted implication, including for covers with repeated members. -/
theorem nyikosProximalSpaceIsShrinking_iff :
    NyikosProximalSpaceIsShrinking ↔
      ∀ (X : Type) [TopologicalSpace X], ProximalSpace X → ShrinkingSpace X := by
  constructor
  · exact fun h X _ hp ↦ shrink_of_quotient (h _ (proximal_quotient hp))
  intro h X t hp ι U ho hu
  obtain ⟨u, rfl, _, D, hd, hw⟩ := hp
  have hX : ProximalSpace X := by
    refine ⟨u, rfl, D, hd, fun s hs z hz ↦ (hw s hs).resolve_left fun he ↦ ?_⟩
    exact (Set.ne_empty_iff_nonempty.mpr ⟨z, mem_iInter.mpr hz⟩) he
  obtain ⟨V, hv, hc⟩ := (h X hX).shrink (range U)
    (by rintro _ ⟨i, rfl⟩; exact ho i) (by rwa [sUnion_range])
  refine ⟨V ∘ U, fun i ↦ hv _ (mem_range_self i), eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨_, ⟨i, rfl⟩, hx⟩ := hc x
  exact mem_iUnion.mpr ⟨i, hx⟩

end TopologyByExample.OpenProblems
