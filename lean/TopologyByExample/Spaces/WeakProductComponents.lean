/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakProductLines
public import TopologyByExample.Theorems.WeakProductSupports
public import Mathlib.Topology.Connected.LocallyConnected

/-!
# Components are the fibres of the activity mask

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Switch

variable {I G : Type} [One G] {L : Set I} [TopologicalSpace G]

theorem same_status {U : Set (Mixed G L)} (hu : IsPreconnected U)
    {x y : Mixed G L} (hx : x ∈ U) (hy : y ∈ U) (i : I) :
    active (y.val i) = active (x.val i) := by
  let f : Mixed G L → Bool := fun z ↦ active (z.val i)
  have hf : Continuous f := active_continuous.comp (continuous_coord i)
  exact (hu.image f hf.continuousOn).subsingleton
    (mem_image_of_mem f hy) (mem_image_of_mem f hx)

theorem component_iff [PreconnectedSpace G] (x y : Mixed G L) :
    y ∈ connectedComponent x ↔ ∀ i, active (y.val i) = active (x.val i) := by
  refine ⟨fun h ↦ same_status isPreconnected_connectedComponent mem_connectedComponent h, ?_⟩
  intro h
  let F := supp x ∪ supp y
  have hf : F.Finite := (supp_finite x).union (supp_finite y)
  let f (v : F → G) : Mixed G L :=
    fill (base G L) hf (fun i ↦ slot (active (x.val i.val)) (v i))
  have hc : Continuous f := (continuous_fill _ hf).comp (continuous_pi fun i ↦
    (slot_continuous _).comp (continuous_apply i))
  have ht (z : Mixed G L) (hz : supp z ⊆ F) (he : ∀ i, active (z.val i) = active (x.val i)) :
      z ∈ range f := by
    refine ⟨fun i ↦ value (z.val i), Subtype.ext (funext fun i ↦ ?_)⟩
    dsimp [f]
    by_cases hi : i ∈ F
    · rw [fill_in hf _ hi]
      exact (congrArg (fun a ↦ slot a (value (z.val i))) (he i).symm).trans (recover _)
    rw [fill_out hf _ hi]
    exact (not_ne_iff.mp fun hn ↦ hi (hz hn)).symm
  exact (isPreconnected_range hc).subset_connectedComponent
    (ht x subset_union_left (fun _ ↦ rfl)) (ht y subset_union_right h)

variable [Infinite I]

theorem no_connected_neighbourhood {x : Mixed G L} {U : Set (Mixed G L)} (hu : U ∈ 𝓝 x) :
    ¬ IsPreconnected U := by
  intro hc
  obtain ⟨S, hf, V, -, hm, he⟩ := cylinder hu
  obtain ⟨i, hi⟩ := hf.infinite_compl.nonempty
  let v : I → Factor G := fun j ↦ slot (!(active (x.val j))) 1
  let y := replaceAt x {i} (finite_singleton i) v
  have hy : y ∈ U := he _ fun j hj ↦ by
    rw [show y.val j = x.val j from replaceAt_out x _ v (ne_of_mem_of_not_mem hj hi)]
    exact hm j
  have h := same_status hc (mem_of_mem_nhds hu) hy i
  rw [show y.val i = v i from replaceAt_in x _ v (mem_singleton i)] at h
  exact (Bool.not_eq_self _).mp ((active_slot _ _).symm.trans h)

theorem not_preconnected : ¬ PreconnectedSpace (Mixed G L) :=
  fun _ ↦ no_connected_neighbourhood (x := centre G L) univ_mem isPreconnected_univ

theorem not_locally_connected : ¬ LocallyConnectedSpace (Mixed G L) := by
  intro h
  obtain ⟨_, hm, hc, -⟩ :=
    locallyConnectedSpace_iff_connected_subsets.mp h (centre G L) univ univ_mem
  exact no_connected_neighbourhood hm hc

theorem not_totally_disconnected [PreconnectedSpace G] [Nontrivial G] :
    ¬ TotallyDisconnectedSpace (Mixed G L) := by
  intro h
  obtain ⟨a, b, hn⟩ := exists_pair_ne G
  obtain ⟨i⟩ := (inferInstance : Nonempty I)
  have hs := (isPreconnected_range (line_continuous (L := L) (G := G) i)).subsingleton
  exact hn (line_injective i (hs (mem_range_self a) (mem_range_self b)))

end Switch

end TopologyByExample.WeakProduct
