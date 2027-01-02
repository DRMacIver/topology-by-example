/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.ForestSystems.Antichain
public import TopologyByExample.Forcing.ForestSystems.Forest
public import TopologyByExample.Forcing.ProperIteration.Souslin
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Souslin.Antichains
import TopologyByExample.Forcing.Souslin.Levels

/-!
# The generic forest antichain

The generic root antichain meets each component outside any prescribed countable set of the ground
model. In an extension with the same first uncountable ordinal, its restriction to each component
is an uncountable antichain in the corresponding ground-model Souslin tree.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel TreePoset CccPrecaliber PPointLimit ProperIteration

/-- The system forcing on the forest of all ground-model Souslin trees. -/
@[expose] noncomputable def forestPoset (V : Set ZFSet.{u}) [TransitiveModel V] : ForcingPoset V :=
  sysPoset forestNodes_mem forestOrder_mem

/-- Restricting the generic antichain to one component meets the complement of each countable
subset of that tree from the ground model. -/
theorem exists_forest_antichain {M : CTM.{u}} {T : ZFSet.{u}} (hTM : T ∈ M.carrier)
    (hT : IsBinarySouslinTreeIn M.carrier T) {G : Set ZFSet.{u}}
    (hG : IsGeneric (forestPoset M.carrier) G) :
    ∃ A ∈ (M.extend _ hG).carrier, A ⊆ T ∧ (∀ x ∈ A, ∀ y ∈ A, x ⊆ y → x = y) ∧
      ∀ Q ∈ M.carrier, IsCountableIn M.carrier Q → ∃ x ∈ A, x ∉ Q := by
  have hTree := mem_trees.mpr ⟨hTM, hT⟩
  have hN := subset_genericExtension _ hG.one_mem
  obtain ⟨A, hA, hsub, hanti, hfresh⟩ := isThinTree_forest.exists_generic_antichain_meeting hG
  refine ⟨forestSection T A, forestSection_mem (hN hTM) hA,
    fun _ hx ↦ sideNodes_subset (mem_forestSection.mp hx).1, ?_, ?_⟩
  · intro x hx y hy hxy
    obtain ⟨-, hx⟩ := mem_forestSection.mp hx
    obtain ⟨-, hy⟩ := mem_forestSection.mp hy
    exact (ZFSet.pair_inj.mp (hanti _ hx _ hy (mem_forestOrder.mpr
      ⟨hsub hx, hsub hy, nodeLe_pair.mpr ⟨rfl, hxy⟩⟩))).2
  · intro Q hQ hQc
    let B := ZFSet.sep (fun c ↦ ∃ x ∈ Q, c = ZFSet.pair T x) (forestNodes M.carrier)
    have hB : B ∈ M.carrier := sep_mem_of_definable (by zfdef) forestNodes_mem
    have hBc : IsCountableIn M.carrier B := by
      refine isCountableIn_of_forestSection hTM hB ?_ ?_
      · intro c hc
        obtain ⟨hc, x, -, rfl⟩ := ZFSet.mem_sep.mp hc
        exact ⟨x, (pair_mem_forestNodes.mp hc).2, rfl⟩
      refine isCountableIn_of_subset (forestSection_mem hTM hB) hQ ?_ hQc
      intro x hx
      obtain ⟨-, y, hy, hxy⟩ := ZFSet.mem_sep.mp (mem_forestSection.mp hx).2
      exact (ZFSet.pair_inj.mp hxy).2.symm ▸ hy
    let target (c : ZFSet.{u}) := ∃ x ∈ T, c = ZFSet.pair T x ∧ x ∉ Q
    have htarget : Definable1 M.carrier target := by
      unfold target
      zfdef
    obtain ⟨c, hc, x, -, rfl, hxQ⟩ := hfresh target htarget fun D hD hDc F hF hsub ↦ by
      obtain ⟨x, hx, hout, hfree⟩ := isRoomy_forestComponent hTree (union_mem hD hB)
        (isCountableIn_union hD hB hDc hBc) hF hsub
      have hxF := pair_mem_forestNodes.mpr ⟨hTree, hx⟩
      refine ⟨_, hxF, fun h ↦ hout (ZFSet.mem_union.mpr (.inl h)),
        ⟨x, sideNodes_subset hx, rfl, fun h ↦ hout (ZFSet.mem_union.mpr (.inr ?_))⟩, hfree⟩
      exact ZFSet.mem_sep.mpr ⟨hxF, x, h, rfl⟩
    exact ⟨x, mem_forestSection.mpr ⟨(pair_mem_forestNodes.mp (hsub hc)).2, hc⟩, hxQ⟩

/-- Every ground-model Souslin tree is destroyed in any further extension with the same `ω₁`. -/
theorem not_isBinarySouslinTreeIn_forest {M : CTM.{u}} {T : ZFSet.{u}} (hTM : T ∈ M.carrier)
    (hT : IsBinarySouslinTreeIn M.carrier T) {G : Set ZFSet.{u}}
    (hG : IsGeneric (forestPoset M.carrier) G) {N : Set ZFSet.{u}} [TransitiveModel N]
    (hN : (M.extend _ hG).carrier ⊆ N) (h1 : aleph1In N = aleph1In M.carrier) :
    ¬ IsBinarySouslinTreeIn N T := by
  intro hTN
  obtain ⟨A, hA, hAT, hanti, hfresh⟩ := exists_forest_antichain hTM hT hG
  have hAc : IsCountableIn N A := hTN.2.2.2.2.2 A (hN hA) hAT fun x hx y hy hne hxy ↦
    hne (hanti x hx y hy hxy)
  obtain ⟨α, hα, hb⟩ := exists_countable_bound (hN hA) hAc
    (R := fun a β ↦ dom a = β)
    ((pureDelta0_dom_eq 0 1).toDefinablePred.of_iff fun _ _ ↦ Iff.rfl)
    fun a ha ↦ ⟨_, hTN.isOrdinal_dom (hAT ha), rfl⟩
  have hα' : α ∈ aleph1In M.carrier := h1 ▸ hα
  have hαM : α ∈ M.carrier := TransitiveModel.trans aleph1In_mem hα'
  let Q := ZFSet.sep (fun t ↦ dom t ∈ α) T
  have hQM : Q ∈ M.carrier := sep_mem_of_definable (by zfdef) hTM
  obtain ⟨x, hx, hxQ⟩ := hfresh Q hQM (isCountableIn_treeBelow hTM hT hα')
  obtain ⟨_, hγ, rfl⟩ := hb x hx
  exact hxQ (ZFSet.mem_sep.mpr ⟨hAT hx, hγ⟩)

/-- Once properness is supplied, the forest forcing destroys every ground-model Souslin tree. -/
theorem destroysSouslinTrees_forest (M : CTM.{u})
    (hproper : IsProperIn M.carrier (forestPoset M.carrier)) :
    DestroysSouslinTrees M (forestPoset M.carrier) := by
  intro G hG T hTM hT
  exact not_isBinarySouslinTreeIn_forest hTM hT hG (fun _ h ↦ h)
    (proper_preserves_aleph1 M _ hproper hG)

assert_standard_axioms exists_forest_antichain
assert_standard_axioms destroysSouslinTrees_forest

end TopologyByExample.Forcing.CompactLSpaces
