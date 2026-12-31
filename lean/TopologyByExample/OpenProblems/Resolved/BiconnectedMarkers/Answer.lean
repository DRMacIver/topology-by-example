/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BiconnectedMarkers.Group
public import TopologyByExample.OpenProblems.Resolved.BiconnectedMarkers.Feasible
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
import TopologyByExample.Theorems.SparseTwin044

/-!
# A biconnected group failing countable metacompactness

The tails of the closed discrete marker levels are decreasing closed
sets with empty intersection. Open supersets would admit a feasible
family of boxes, and hence a common point of the group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.BiconnectedMarkers

open TopologicalSpace
open Cardinal hiding univ


open BiconnectedGroups

open FrontierMined

private theorem plentiful_level {G : GroupSpace}
    (e : ℝ ≃ ℕ × ℕ × ℝ) (v : ℝ → G) (s : ℝ ↪ Stage) (u : I → Row)
    (h : ∀ r, Marks u (fun z ↦ (e z).2.1) r (s r) (v r).val)
    {U : Set Row} (n : ℕ) (hu : ∀ r, (e r).1 = n → (v r).val ∈ U) :
    Plenty u U := by
  intro k
  let r (a : ℝ) := e.symm (n,k,a)
  have hr : Injective (s ∘ r) :=
    s.injective.comp fun _ _ he ↦ (Prod.mk.inj (Prod.mk.inj (e.symm.injective he)).2).2
  have hz (a : ℝ) (i : I) : ∃ t ∈ entry ℝ k i,
      wish i (s (r a)) = none → (v (r a)).val i = above u i t := by
    by_cases hi : wish i (s (r a)) = none
    · obtain ⟨t,ht,he⟩ := h (r a) i hi
      exact ⟨t,by simpa only [r,Equiv.apply_symm_apply] using ht,fun _ ↦ he⟩
    obtain ⟨t,ht⟩ := entry_ne ℝ k i
    exact ⟨t,ht,fun he ↦ (hi he).elim⟩
  choose t ht he using hz
  refine ⟨fun a ↦ (v (r a)).val,t,fun a ↦ hu _ (by simp [r]),ht,fun i ↦ ?_⟩
  exact ((finite_wish i).preimage hr.injOn).subset fun a ha h ↦ ha (he a i h)

/-- A biconnected topological group which is not countably metacompact. -/
theorem op7322 : Curated100Frontier7322 := by
  have hc : #ℝ = #(ℕ × ℕ × ℝ) := by
    simp only [mk_prod,lift_id,mk_nat,mk_real,aleph0_mul_continuum]
  obtain ⟨e⟩ := Cardinal.eq.mp hc
  obtain ⟨G,hb,hg,u,s,v,hv,hd,ht,h⟩ := group_exists (fun r ↦ (e r).2.1)
  refine ⟨G,inferInstance,PolishSpaces.admitsTopologicalGroupStructure_of_addGroup,hb,?_⟩
  intro hm
  let F (n : ℕ) := v '' {r | n ≤ (e r).1}
  have hf (n) : IsClosed (F n) :=
    isClosed_of_subset_discrete_closed (image_subset_range _ _)
      (isDiscrete_iff_discreteTopology.mpr ht) hd
  have ha : Antitone F := fun _ _ h ↦ image_mono fun _ hr ↦ h.trans hr
  have hz : ⋂ n, F n = ∅ := by
    refine eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
    obtain ⟨r,-,rfl⟩ := mem_iInter.mp hx 0
    obtain ⟨r',hr',he⟩ := mem_iInter.mp hx ((e r).1 + 1)
    obtain rfl := hv he
    exact (Nat.not_succ_le_self _) hr'
  obtain ⟨V,ho,hfv,he⟩ := exists_open_supersets_of_countablyMetacompactSpace F hf ha hz
  choose U hu hu' using fun n ↦ isOpen_induced_iff.mp (ho n)
  have hp (n) : Plenty u (U n) := by
    refine plentiful_level e v s u h n fun r hr ↦ ?_
    exact show v r ∈ Subtype.val ⁻¹' U n from
      (hu' n).symm.subset (hfv n ⟨r,hr.ge,rfl⟩)
  obtain ⟨b,hb,hsub⟩ := feasible_inside hu hp
  obtain ⟨x,hx⟩ := hg b hb
  apply eq_empty_iff_forall_notMem.mp he x
  refine mem_iInter.mpr fun n ↦ ?_
  obtain ⟨m,hm⟩ := hx n
  exact (hu' n).subset (hsub n m hm)

end TopologyByExample.OpenProblems.Resolved.BiconnectedMarkers
