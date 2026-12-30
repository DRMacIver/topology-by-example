/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveTree.Space
public import Mathlib.Topology.Separation.GDelta

/-!
# Restriction to an initial segment of the code

At any fixed countable height the restrictions of all codes form a
countable set. The codes of nodes on that level alone are dense in
the corresponding binary cube.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveTree

open SuslinLine

namespace Data

variable {Y : Type} (D : Data Y)

/-- The code below a given level. -/
def low (a : OmegaOne) (x : D.Space) (i : Iio a) := D.code x i.val

/-- Restricted codes of the nodes on one level. -/
def layer (a : OmegaOne) : Set (Iio a → Bool) :=
  D.low a '' {x | D.tree.height x = a}

/-- The restricted code takes at most countably many distinct values. -/
theorem low_countable (a : OmegaOne) : (range (D.low a)).Countable := by
  refine (((SouslinDowker.ofBinary D.tree).countable_below a).image
    (D.low a)).mono (range_subset_iff.mpr fun x ↦ ?_)
  rcases le_total (D.tree.height x) a with h | h
  · exact ⟨x,h,rfl⟩
  obtain ⟨s,hs,hp⟩ := D.tree.initial x a h
  refine ⟨s,hs.le,funext fun i ↦ ?_⟩
  exact (D.bit_prefix hp (hs.symm ▸ i.property)).symm

/-- The nodes at one level realize every finite pattern on the earlier
coordinates. -/
theorem layer_dense (a : OmegaOne) : Dense (D.layer a) := by
  refine dense_iff_inter_open.mpr ?_
  rintro U hu ⟨b,hb⟩
  obtain ⟨F,J,hj,hJ⟩ := isOpen_pi_iff.mp hu b hb
  obtain ⟨s,hs⟩ := (SouslinDowker.ofBinary D.tree).onto ⊥
  change D.tree.height s = ⊥ at hs
  let f (i : OmegaOne) := if h : i < a then b ⟨i,h⟩ else false
  obtain ⟨u,-,he⟩ := D.force_bits (F.image Subtype.val) f s
    (fun _ _ h ↦ (not_lt_bot (hs ▸ h)).elim)
  obtain ⟨z,hz,huz⟩ := D.tree.normal u (max a (D.tree.height u)) (le_max_right _ _)
  obtain ⟨x,hx,hxz⟩ := D.tree.initial z a (hz.symm ▸ le_max_left _ _)
  refine ⟨D.low a x,hJ ?_,x,hx,rfl⟩
  intro i hi
  have h : D.low a x i = b i := by
    change D.bit x i.val = b i
    rw [← D.bit_prefix hxz (hx.symm ▸ i.property),
      he z huz i.val (Finset.mem_image_of_mem _ hi)]
    simp [f,show i.val < a from i.property]
  exact h.symm ▸ (hj i hi).2

variable [TopologicalSpace Y]

/-- Every condition on one restricted code defines a Gδ subset of the space. -/
theorem low_gdelta (a : OmegaOne) (A : Set (Iio a → Bool)) :
    IsGδ (D.low a ⁻¹' A) := by
  have h : Continuous (D.low a) :=
    continuous_pi fun i ↦ (continuous_apply i.val).comp D.continuous_code
  have he : D.low a ⁻¹' A = D.low a ⁻¹' (range (D.low a) \ A)ᶜ := by
    ext x
    simp only [mem_preimage,mem_compl_iff,Set.mem_sdiff,mem_range_self,true_and,not_not]
  rw [he]
  exact ((D.low_countable a).mono sdiff_subset).isGδ_compl.preimage h

end Data

end TopologyByExample.ProjectiveTree
