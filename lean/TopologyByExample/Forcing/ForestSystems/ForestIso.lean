/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.TreePoset.Iso
public import TopologyByExample.Forcing.ForestSystems.Guide
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Isomorphisms on the systems of a forest

An isomorphism moves a node's tree and fixes its hereditarily countable binary sequence.
Comparability across the two submodels forces the corresponding tree to be fixed.
The countability of each system identifies its image node by node.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel ProperIteration PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {θ K₁ K₂ h T R p x y E a : ZFSet.{u}} {j : ℕ}

private theorem map_tree_pair (H : IsoPair V θ K₁ K₂ h)
    {S z : ZFSet.{u}} (hS : S ∈ TreePoset.trees V) (hz : z ∈ S)
    (hK : ZFSet.pair S z ∈ K₁) :
    apply h (ZFSet.pair S z) = ZFSet.pair (apply h S) z := by
  obtain ⟨hSK, hzK⟩ := H.model₁.unpair hK
  rw [H.map_pair hSK hzK, H.fix hzK (TreePoset.node_hered hS hz)]

/-- Comparability between a node and the image of another node fixes that other node. -/
theorem nodeLe_cross_fix (H : IsoPair V θ K₁ K₂ h)
    (hx : x ∈ TreePoset.nodes V) (hy : y ∈ TreePoset.nodes V) (hxK : x ∈ K₁) (hyK : y ∈ K₁)
    (hle : TreePoset.NodeLe x (apply h y) ∨ TreePoset.NodeLe (apply h y) x) :
    apply h y = y := by
  obtain ⟨A, hA, v, hv, rfl⟩ := TreePoset.mem_nodes.mp hx
  obtain ⟨B, hB, w, hw, rfl⟩ := TreePoset.mem_nodes.mp hy
  obtain ⟨hAK, _⟩ := H.model₁.unpair hxK
  obtain ⟨hBK, _⟩ := H.model₁.unpair hyK
  rw [map_tree_pair H hB hw hyK, TreePoset.nodeLe_pair, TreePoset.nodeLe_pair] at hle
  have he : A = apply h B := hle.elim And.left fun h ↦ h.1.symm
  have hBA := TreePoset.tree_eq H hA hAK hB hBK he
  rw [map_tree_pair H hB hw hyK, ← he, hBA]

/-- The isomorphism preserves extension of nodes in both directions. -/
theorem nodeLe_map_iff (H : IsoPair V θ K₁ K₂ h) (hxK : x ∈ K₁) (hyK : y ∈ K₁) :
    TreePoset.NodeLe x y ↔ TreePoset.NodeLe (apply h x) (apply h y) := by
  have ht := H.transfer_list (TreePoset.pureDelta0_nodeLe (i := 0) (j := 1)) [x, y]
    (by simp [hxK, hyK]) hxK
  exact ht

private theorem node_code_mem (H : Model V θ K₁) (hTV : T ∈ V) (hpK : p ∈ K₁)
    (hp : IsSys T R p) (h : Nd p j E a) : ZFSet.pair (zfNat j) (ZFSet.pair E a) ∈ K₁ :=
  H.countable_subset hpK (isCountableIn_sys hTV (H.trans hpK) hp) h

private theorem nd_components_mem (H : Model V θ K₁) (hTV : T ∈ V) (hpK : p ∈ K₁)
    (hp : IsSys T R p) (h : Nd p j E a) : E ∈ K₁ ∧ a ∈ K₁ :=
  H.unpair (H.unpair (node_code_mem H hTV hpK hp h)).2

/-- The domain of a system in the submodel is contained in the submodel. -/
theorem inDom_mem_submodel (H : Model V θ K₁) (hTV : T ∈ V) (hpK : p ∈ K₁)
    (hp : IsSys T R p) (hx : InDom p x) : x ∈ K₁ := by
  obtain ⟨j, E, a, hn, hx⟩ := hx
  have hE := (nd_components_mem H hTV hpK hp hn).1
  exact H.countable_subset hE (isCountableIn_of_finite (H.trans hE) (hp.fin hn)) hx

private theorem map_node_code (H : IsoPair V θ K₁ K₂ h) (hTV : T ∈ V) (hpK : p ∈ K₁)
    (hp : IsSys T R p) (hn : Nd p j E a) :
    apply h (ZFSet.pair (zfNat j) (ZFSet.pair E a)) =
      ZFSet.pair (zfNat j) (ZFSet.pair (apply h E) (apply h a)) := by
  obtain ⟨hE, ha⟩ := nd_components_mem H.model₁ hTV hpK hp hn
  have hj := (H.model₁.unpair (node_code_mem H.model₁ hTV hpK hp hn)).1
  have hj' : apply h (zfNat j) = zfNat j :=
    H.fix hj (ordinal_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In
      (omega_subset_aleph1In (zfNat_mem_omega j)))
  rw [H.map_pair hj (H.model₁.pair hE ha), hj', H.map_pair hE ha]

/-- The image of a system contains the image of each node at the same level. -/
theorem nd_map (H : IsoPair V θ K₁ K₂ h) (hTV : T ∈ V) (hpK : p ∈ K₁)
    (hp : IsSys T R p) (hn : Nd p j E a) :
    Nd (apply h p) j (apply h E) (apply h a) := by
  have him := (H.mem_iff (node_code_mem H.model₁ hTV hpK hp hn) hpK).mp hn
  rwa [map_node_code H hTV hpK hp hn] at him

/-- The domain of the image of a system consists precisely of the images of its domain. -/
theorem isSys_inDom_map_iff (H : IsoPair V θ K₁ K₂ h) (hTV : T ∈ V) (hpK : p ∈ K₁)
    (hp : IsSys T R p) : InDom (apply h p) y ↔ ∃ z, InDom p z ∧ apply h z = y := by
  constructor
  · rintro ⟨j, E', a', hn, hy⟩
    obtain ⟨u, hu, he⟩ := (H.mem_image hpK (isCountableIn_sys hTV (H.model₁.trans hpK) hp)).mp hn
    obtain ⟨k, E, a, rfl⟩ := hp.shape u hu
    have hu' : Nd p k E a := hu
    have hE := (nd_components_mem H.model₁ hTV hpK hp hu').1
    rw [map_node_code H hTV hpK hp hu'] at he
    obtain ⟨_, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨hEE, _⟩ := ZFSet.pair_inj.mp he'
    obtain ⟨z, hz, rfl⟩ := (H.mem_image hE
      (isCountableIn_of_finite (H.model₁.trans hE) (hp.fin hu'))).mp (hEE ▸ hy)
    exact ⟨z, ⟨k, E, a, hu', hz⟩, rfl⟩
  · rintro ⟨z, ⟨j, E, a, hn, hz⟩, rfl⟩
    have hE := (nd_components_mem H.model₁ hTV hpK hp hn).1
    exact ⟨j, _, _, nd_map H hTV hpK hp hn, (H.mem_image hE
      (isCountableIn_of_finite (H.model₁.trans hE) (hp.fin hn))).mpr ⟨z, hz, rfl⟩⟩

assert_standard_axioms nodeLe_cross_fix
assert_standard_axioms nodeLe_map_iff
assert_standard_axioms isSys_inDom_map_iff

end TopologyByExample.Forcing.CompactLSpaces
