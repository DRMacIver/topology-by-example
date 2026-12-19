/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ArclessAttachmentBase
public import TopologyByExample.Theorems.CutPoints
import TopologyByExample.Operators.ArclessAttachmentCore
import TopologyByExample.Operators.ArclessAttachmentTopology

/-!
# Cut points at the roots of attached copies

Deleting a root makes its punctured copy clopen. The next copy supplies a
point outside that clopen set even when the two roots coincide.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set

namespace TopologyByExample.ArclessAttachment

variable {X T : Type*} [TopologicalSpace X] [TopologicalSpace T] [T1Space X] [T1Space T]
  [Nontrivial T] (d : ℕ → X) (r : ℕ → T)

/-- The complement of every point of attachment is disconnected. -/
public theorem not_isPreconnected_compl_root (n : ℕ) :
    ¬IsPreconnected ({core d r (d n)}ᶜ : Set (Space d r)) := by
  let U := ({core d r (d n)}ᶜ : Set (Space d r))
  have hex (m : ℕ) : ∃ z : U, z.val ∈ active d r m := by
    obtain ⟨t, ht⟩ := exists_ne (r m)
    have hz : leaf d r m t ∈ active d r m := active_leaf ht
    exact ⟨⟨_, fun he ↦ not_core_of_active hz ⟨d n, he.symm⟩⟩, hz⟩
  have hc : IsClopen ((Subtype.val : U → Space d r) ⁻¹' active d r n) :=
    clopen_active continuous_subtypeVal fun z ↦ z.property
  intro h
  have : PreconnectedSpace U := isPreconnected_iff_preconnectedSpace.mp h
  obtain ⟨z, hz⟩ := hex (n + 1)
  have hn : z.val ∈ active d r n := (hc.eq_univ (hex n)).symm.subset (mem_univ z)
  exact (Nat.lt_succ_self n).ne (active_unique hn hz)

/-- Attaching countably many copies of a nontrivial preconnected T₁ space to
a preconnected T₁ core produces a space with a cut point. -/
public theorem hasCutPoint [PreconnectedSpace X] [PreconnectedSpace T] :
    HasCutPoint (Space d r) where
  toPreconnectedSpace := (preconnectedSpace_iff d r).mpr inferInstance
  exists_point := ⟨core d r (d 0), not_isPreconnected_compl_root d r 0⟩

end TopologyByExample.ArclessAttachment
