/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionDense

/-!
# Clopen sets on dense subspaces

Where a subspace is dense in the original topology, clopen
subsets of its refinement are relatively open in the original
topology.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement

variable {X : Type} [TopologicalSpace X] {κ : Cardinal.{0}}
  {S : Set (Space X κ)}

theorem subspace_patch {A : Set S} (ha : IsOpen A) {p : S} (hp : p ∈ A) :
    ∃ U : Set X, IsOpen U ∧ toBase p.val ∈ U ∧ ∃ N ∈ ideal X κ,
      ∀ y : S, toBase y.val ∈ U → toBase y.val ∉ N → y ∈ A := by
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ha
  obtain ⟨U, hu, hx, N, hn, h⟩ := isOpen_iff.mp hv _ hp
  exact ⟨U, hu, hx, N, hn, fun y hy he ↦ h (a := toBase y.val) ⟨hy, he⟩⟩

theorem clopen_patch {A : Set S} (ha : IsClopen A) {p : S} (hp : p ∈ A)
    {W : Set X} (hw : IsOpen W) (hpw : toBase p.val ∈ W) (hs : W ⊆ closure (toBase '' S)) :
    ∃ G : Set X, IsOpen G ∧ toBase p.val ∈ G ∧ ∀ y : S, toBase y.val ∈ G → y ∈ A := by
  obtain ⟨U, hu, hx, N, hn, h⟩ := subspace_patch ha.2 hp
  refine ⟨W ∩ U, hw.inter hu, ⟨hpw, hx⟩, fun y hy ↦ by_contra fun hya ↦ ?_⟩
  obtain ⟨V, hv, hyy, E, he, h'⟩ := subspace_patch ha.1.isOpen_compl hya
  have hne : ((W ∩ U) ∩ V).Nonempty := ⟨_, hy, hyy⟩
  have hnd := (mem_ideal.mp hn).1.union (mem_ideal.mp he).1
  obtain ⟨x, hxm⟩ := open_piece ((hw.inter hu).inter hv) hne hnd
  obtain ⟨_, ⟨⟨⟨-, hzu⟩, hzv⟩, hn⟩, z, hz, rfl⟩ :=
    mem_closure_iff.mp (hs hxm.1.1.1) _
      (((hw.inter hu).inter hv).sdiff isClosed_closure) hxm
  exact h' ⟨z, hz⟩ hzv (fun e ↦ hn (subset_closure (.inr e)))
    (h ⟨z, hz⟩ hzu (fun e ↦ hn (subset_closure (.inl e))))

end TopologyByExample.ThinDeletion
