/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.Networks

/-!
# Collectionwise separation without point separation

Lindelöfness bounds the size of a discrete family of closed sets. In an ultranormal
space every neighbourhood of the diagonal contains the relation of belonging to
the same connected component.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Every Lindelöf normal space is collectionwise normal. -/
theorem collectionwiseNormal_of_lindelof [LindelofSpace X] [NormalSpace X] :
    CollectionwiseNormalSpace X := by
  constructor
  intro S hc hd
  have : Countable S := (countable_layer hd.locallyFinite).to_subtype
  obtain ⟨n, hn⟩ := Countable.exists_injective_nat S
  have sep (i : S) : SeparatedNhds i.val (⋃ j ∈ ({i} : Set S)ᶜ, j.val) := by
    apply normal_separation (hc _ i.property) (hd.isClosed_biUnion (fun j ↦ hc _ j.property) _)
    refine disjoint_left.mpr fun x hx h ↦ ?_
    obtain ⟨j, hj, hjx⟩ := mem_iUnion₂.mp h
    exact disjoint_left.mp (hd.pairwiseDisjoint (show j ≠ i from hj)) hjx hx
  choose U V hu hv hsub hrest hdis using sep
  let W (i : S) := U i ∩ ⋂ j ∈ n ⁻¹' Iio (n i), V j
  have dis (i j : S) (h : n i < n j) : Disjoint (W i) (W j) :=
    (hdis i).mono inter_subset_left (inter_subset_right.trans (iInter₂_subset i h))
  refine ⟨W, fun i ↦ (hu i).inter ?_, fun i x hx ↦ ⟨hsub i hx, ?_⟩, fun i j h ↦ ?_⟩
  · exact ((finite_Iio _).preimage hn.injOn).isOpen_biInter fun j _ ↦ hv j
  · exact mem_iInter₂.mpr fun j hj ↦ hrest j (mem_iUnion₂.mpr
      ⟨i, fun h ↦ (show n j < n i from hj).ne (congrArg n (show i = j from h)).symm, hx⟩)
  · exact (lt_or_gt_of_ne (hn.ne h)).elim (dis i j) fun hji ↦ (dis j i hji).symm

/-- Every ultranormal space with open connected components is strongly collectionwise normal. -/
theorem stronglyCollectionwiseNormal_of_openComponents (ho : LocalHomotopy.OpenComponents X)
    [UltranormalSpace X] : StronglyCollectionwiseNormalSpace X := by
  constructor
  intro R hR
  refine ⟨fun x y ↦ connectedComponent x = connectedComponent y, fun x ↦ ?_, ?_⟩
  · obtain ⟨s, hs, hconn⟩ := ho x
    obtain ⟨U, hsub, hu, hx⟩ := mem_nhds_iff.mp hs
    have he (y : X) (hy : y ∈ U) : connectedComponent y = connectedComponent x :=
      connectedComponent_eq_iff_mem.mpr (hconn.subset_connectedComponent (hsub hx) (hsub hy))
    exact ⟨U, hu, hx, fun y hy z hz ↦ (he y hy).trans (he z hz).symm⟩
  · intro x y z hxy hyz
    have h : ¬ Disjoint (closure {x}) (closure {z}) := by
      intro hd
      obtain ⟨U, hu, hux, huz⟩ := UltranormalSpace.out _ _ isClosed_closure isClosed_closure hd
      have hz : z ∈ connectedComponent x := connectedComponent_eq_iff_mem.mp (hxy.trans hyz).symm
      exact huz (subset_closure (mem_singleton z))
        (hu.connectedComponent_subset (hux (subset_closure (mem_singleton x))) hz)
    obtain ⟨w, hwx, hwz⟩ := not_disjoint_iff.mp h
    obtain ⟨V, hv, hwv, hr⟩ := hR w
    exact hr x ((specializes_iff_mem_closure.mpr hwx).mem_open hv hwv)
      z ((specializes_iff_mem_closure.mpr hwz).mem_open hv hwv)

end TopologyByExample
