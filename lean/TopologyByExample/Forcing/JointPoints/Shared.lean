/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointPoints.Family
public import TopologyByExample.Forcing.ProperIteration.Pic
import TopologyByExample.Forcing.PartitionForcing.SmallSets
import TopologyByExample.Forcing.TreePoset.Iso

/-!
# Isomorphisms at shared indices

Each component of an index is a set of hereditarily countable objects.
Even if that set is large, an isomorphism fixes it when both models
contain it. Compare the set and its image on the range model, using the
inverse isomorphism to check the reverse inclusion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Joint

open TransitiveModel ProperIteration
open PartitionForcing (real_mem_heredCardLtIn)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I i θ K₁ K₂ h : ZFSet.{u}}

private theorem fixed_set (H : IsoPair V θ K₁ K₂ h) {x : ZFSet.{u}}
    (hs : x ⊆ heredCardLtIn V (aleph1In V)) (hx : x ∈ K₁) (hx' : x ∈ K₂) : apply h x = x := by
  obtain ⟨g, G, he⟩ := H.symm
  refine H.model₂.eq_of_forall_mem_iff (H.image hx) hx' fun y hy ↦ ?_
  obtain ⟨a, ha, rfl⟩ := H.preimage hy
  rw [← H.mem_iff ha hx]
  constructor
  · intro h
    rwa [H.fix ha (hs h)]
  · intro h
    rwa [← G.fix hy (hs h), he a ha] at h

/-- An index in both submodels is fixed by the isomorphism. -/
theorem System.fixed_index (S : System V I) (H : IsoPair V θ K₁ K₂ h)
    (hi : i ∈ I) (h1 : i ∈ K₁) (h2 : i ∈ K₂) : apply h i = i := by
  have hp : ZFSet.prod (realsIn V) (realsIn V) ⊆ heredCardLtIn V (aleph1In V) := by
    intro p hp
    obtain ⟨u, hu, v, hv, rfl⟩ := ZFSet.mem_prod.mp hp
    exact pair_mem_heredCardLtIn aleph1In_mem isRegularCardinalIn_aleph1In omega_mem_aleph1In
      (real_mem_heredCardLtIn hu) (real_mem_heredCardLtIn hv)
  rw [S.eq i hi] at h1 h2 ⊢
  obtain ⟨hr, hft⟩ := H.model₁.unpair h1
  obtain ⟨hf, ht⟩ := H.model₁.unpair hft
  obtain ⟨hr', hft'⟩ := H.model₂.unpair h2
  obtain ⟨hf', ht'⟩ := H.model₂.unpair hft'
  rw [H.map_pair hr hft, H.map_pair hf ht, fixed_set H ((S.sub_rel i hi).trans hp) hr hr',
    fixed_set H ((S.sub_fam i hi).trans hp) hf hf', fixed_set H (fun _ hx ↦
      real_mem_heredCardLtIn (S.sub_omitted i hi hx)) ht ht']

end TopologyByExample.Forcing.CompactPoints.Joint
