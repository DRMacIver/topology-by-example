/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Fibres
public import TopologyByExample.Theorems.LuzinResolution.Invariant

/-!
# Unresolved subsets of the axis

Closed subsets of the axis avoiding the sites lift homeomorphically.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Components

open Metric

variable {K : Set ℝ}

variable {E : Set ℝ}

/-- Positions along any axis interval or closed subset are all attained. -/
theorem positions (E : Set ℝ) (hb : K ⊆ Icc (-1 : ℝ) 1) : t '' axis E K = K := by
  refine Subset.antisymm (image_subset_iff.mpr fun _ hp ↦ (mem_axis.mp hp).1) ?_
  intro x hx
  let p := up E (x, 0, 0) ⟨abs_le.mpr (hb hx), by simp⟩
  exact ⟨p, mem_axis.mpr ⟨hx, rfl⟩, rfl⟩

/-- Away from the sites the position uniquely determines a point
of the axis. -/
theorem separates (hd : Disjoint K E) : InjOn t (axis E K) := by
  intro p hp q hq ht
  obtain ⟨hk, hv⟩ := mem_axis.mp hp
  have hw := (mem_axis.mp hq).2
  have hu : u p = 0 := abs_eq_zero.mp (le_antisymm ((abs_u p).trans_eq hv) (abs_nonneg _))
  have hu' : u q = 0 := abs_eq_zero.mp (le_antisymm ((abs_u q).trans_eq hw) (abs_nonneg _))
  have hb : base p = base q := Prod.ext ht (Prod.ext (hu.trans hu'.symm) (hv.trans hw.symm))
  refine point_eq hb fun x ↦ determined hb fun h ↦ ?_
  exact disjoint_left.mp hd hk (h.1.symm ▸ x.property)

/-- The part of the axis indexed by a closed set avoiding the sites
is a copy of that set. -/
theorem axis_homeo (hk : IsClosed K) (hb : K ⊆ Icc (-1 : ℝ) 1) (hd : Disjoint K E) :
    Nonempty (axis E K ≃ₜ K) := by
  have hc : IsClosed (axis E K) := by
    rw [show axis E K = {p : Space E | t p ∈ K ∧ v p = 0} from Set.ext fun _ ↦ mem_axis]
    exact (hk.preimage continuous_t).inter (isClosed_eq continuous_v continuous_const)
  have : CompactSpace (axis E K) := isCompact_iff_compactSpace.mp hc.isCompact
  let f (p : axis E K) : K := ⟨t p.val, (mem_axis.mp p.property).1⟩
  have hf : Continuous f := (continuous_t.comp continuous_subtypeVal).subtype_mk _
  have hi : Injective f := fun p q he ↦
    Subtype.ext (separates hd p.property q.property (congrArg Subtype.val he))
  have hs : Surjective f := by
    intro x
    obtain ⟨p, hp, he⟩ := (show x.val ∈ t '' axis E K by rw [positions _ hb]; exact x.property)
    exact ⟨⟨p, hp⟩, Subtype.ext he⟩
  exact ⟨hf.homeoOfEquivCompactToT2 (f := Equiv.ofBijective f ⟨hi, hs⟩)⟩

end Components

end TopologyByExample.LuzinResolution
