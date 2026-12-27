/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionGrids
public import TopologyByExample.Theorems.DispersionPoint
public import Mathlib.Topology.Connected.LocallyConnected

/-!
# A connected partition of the square

Separate a closed rectangle with dense interior from the
complementary open grid. Each part stays connected.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement

variable {X : Type} [TopologicalSpace X] [ConnectedSpace X] [PerfectSpace X]
  [T2Space X] [LocallyConnectedSpace X] [Nontrivial X] {κ : Cardinal.{0}}

theorem no_biconnected : ¬BiconnectedSpace (Space (X × X) κ) := by
  intro h
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  obtain ⟨V, W, hv, hw, ha, hb, hd⟩ := t2_separation hab
  obtain ⟨U, hu, ho, hU, hc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
    (inferInstance : LocallyConnectedSpace X) a V (hv.mem_nhds ha)
  have hB : b ∉ closure U := by
    intro h'
    obtain ⟨x, hx, hxu⟩ := mem_closure_iff.mp h' W hw hb
    exact disjoint_left.mp hd (hu hxu) hx
  obtain ⟨z, hz, hza⟩ := mem_closure_iff.mp (dense_compl_singleton a a) U ho hU
  let S := closure (U ×ˢ U)
  let p := toBase (J := ideal (X × X) κ)
  have hS : IsPreconnected (p ⁻¹' S) :=
    connected_over (hc.2.prod hc.2).closure (ho.prod ho) Subset.rfl
      (subset_closure.trans subset_closure)
  have hT : IsPreconnected (p ⁻¹' Sᶜ) := by
    have he : Sᶜ = (closure U)ᶜ ×ˢ Set.univ ∪ Set.univ ×ˢ (closure U)ᶜ := by
      ext x
      simp [S, closure_prod_eq, imp_iff_not_or]
    apply connected_over _ (isClosed_closure (s := U ×ˢ U)).isOpen_compl
      subset_closure subset_closure
    rw [he]
    exact grid isPreconnected_univ isPreconnected_univ ⟨b, hB⟩ ⟨b, hB⟩
      (subset_univ _) (subset_univ _)
  rcases h.partition_subsingleton _ _ hS hT disjoint_compl_right
      (union_compl_self (p ⁻¹' S)) with hs | ht
  · exact hza (congrArg Prod.fst (congrArg p (hs
      (show p.symm (z, a) ∈ p ⁻¹' S from subset_closure ⟨hz, hU⟩)
      (show p.symm (a, a) ∈ p ⁻¹' S from subset_closure ⟨hU, hU⟩))))
  have hm (y : X) : p.symm (y, b) ∈ p ⁻¹' Sᶜ := by
    change (y, b) ∉ closure (U ×ˢ U)
    rw [closure_prod_eq]
    exact fun h ↦ hB h.2
  exact hab (congrArg Prod.fst (congrArg p (ht (hm a) (hm b))))

end TopologyByExample.ThinDeletion
