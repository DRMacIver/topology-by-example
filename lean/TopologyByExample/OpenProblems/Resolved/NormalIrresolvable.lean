/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.OpenProblems.StrictExtent
import TopologyByExample.OpenProblems.Resolved.ExtentOmega
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Tactic

/-!
# Connected normal irresolvable spaces have large extent

A nonempty open subset of an infinite connected normal `T₁` space has at least continuum many
points, because a Urysohn function that vanishes outside it takes every value in `(0, 1]` on it.
By the theorem of Juhász, Soukup and Szentmiklóssy on regular spaces of small extent, such a space
is `ω`-resolvable unless its extent is at least the continuum. In particular connected regular
Lindelöf `T₁` spaces with more than one point are `ω`-resolvable.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.NormalIrresolvable

open Cardinals

/-- Nonempty open subsets of a connected normal `T₁` space with at least two points have at least
continuum many points. -/
theorem continuum_le_mk_of_isOpen {X : Type} [TopologicalSpace X] [T1Space X] [NormalSpace X]
    [ConnectedSpace X] [Nontrivial X] {U : Set X} (hU : IsOpen U) (hne : U.Nonempty) :
    𝔠 ≤ #U := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨y, hy⟩ := exists_ne x
  obtain ⟨f, hf0, hf1, -⟩ := exists_continuous_zero_one_of_isClosed
    (hU.isClosed_compl.union (isClosed_singleton (x := y))) (isClosed_singleton (x := x)) (by
      rw [disjoint_singleton_right]
      rintro (h | h)
      exacts [h hx, hy h.symm])
  have hsub : Ioc (0 : ℝ) 1 ⊆ f '' U := by
    intro r hr
    obtain ⟨z, hz⟩ := mem_range_of_exists_le_of_exists_ge f.continuous
      ⟨y, (hf0 (Or.inr rfl)).trans_le hr.1.le⟩ ⟨x, hr.2.trans_eq (hf1 rfl).symm⟩
    refine ⟨z, ?_, hz⟩
    by_contra hzU
    exact hr.1.ne ((hf0 (Or.inl hzU)).symm.trans hz)
  exact (mk_Ioc_real one_pos).symm.trans_le ((mk_le_mk_of_subset hsub).trans mk_image_le)

/-- A connected normal `T₁` space with at least two points and extent less than the continuum is
`ω`-resolvable. -/
theorem omegaResolvableSpace_of_extent_lt {X : Type} [TopologicalSpace X] [T1Space X]
    [NormalSpace X] [ConnectedSpace X] [Nontrivial X] (h : extent X < 𝔠) :
    OmegaResolvableSpace X :=
  have : T4Space X := ⟨⟩
  ExtentResolvability.op11743 X fun _ hU hne ↦ h.trans_le (continuum_le_mk_of_isOpen hU hne)

/-- A connected normal `T₁` irresolvable space with at least two points has extent at least the
continuum. -/
theorem continuum_le_extent {X : Type} [TopologicalSpace X] [T1Space X] [NormalSpace X]
    [ConnectedSpace X] [Nontrivial X] (h : ¬ IsResolvableSpace X) : 𝔠 ≤ extent X := by
  by_contra! hlt
  obtain ⟨A, B, hAB⟩ := (omegaResolvableSpace_of_extent_lt hlt).resolvable
  exact h ⟨A, B, hAB⟩

/-- A connected regular Lindelöf `T₁` space with at least two points is `ω`-resolvable. -/
theorem omegaResolvableSpace_of_lindelof {X : Type} [TopologicalSpace X] [T1Space X]
    [RegularSpace X] [LindelofSpace X] [ConnectedSpace X] [Nontrivial X] :
    OmegaResolvableSpace X := by
  refine omegaResolvableSpace_of_extent_lt (lt_of_le_of_lt ?_ aleph0_lt_continuum)
  refine (extent_le_iff le_rfl).mpr fun D hD hd ↦ ?_
  rw [le_aleph0_iff_set_countable]
  have := isLindelof_iff_lindelofSpace.mp hD.isLindelof
  have := hd.to_subtype
  exact countable_coe_iff.mp countable_of_Lindelof_of_discrete

end TopologyByExample.OpenProblems.Resolved.NormalIrresolvable
