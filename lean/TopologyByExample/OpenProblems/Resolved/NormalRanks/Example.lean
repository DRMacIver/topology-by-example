/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalRanks.Normal
public import TopologyByExample.OpenProblems.Resolved.NormalRanks.Covers
public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# The normal discretely Lindelöf example given a continuous scale

Transport the topology along an embedding into the small universe and
record both covering properties on the same space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.NormalRanks

open Opit2Ch18To37 SetTheoreticFlagship

theorem example_of_scale (s : Scale) :
    ∃ (X : Type) (_ : TopologicalSpace X), NormalSpace X ∧ T1Space X ∧
      IsDiscretelyLindelof X ∧ LinearlyLindelofSpace X ∧ ¬ LindelofSpace X := by
  let X := Shrink.{0} s.Pt
  let : TopologicalSpace X := TopologicalSpace.induced (equivShrink s.Pt).symm inferInstance
  let e : X ≃ₜ s.Pt :=
    { toEquiv := (equivShrink s.Pt).symm
      continuous_toFun := continuous_induced_dom
      continuous_invFun := continuous_induced_rng.2 (by simpa using continuous_id) }
  have h : ∀ D : Set X, IsDiscrete D → IsLindelof (closure D) := by
    intro D hd
    have he := s.discrete_lindelof (hd.image e.isInducing)
    rw [← e.image_closure D] at he
    exact e.isInducing.isLindelof_iff.mpr he
  have : T2Space X := T2Space.of_injective_continuous e.injective e.continuous
  refine ⟨X, inferInstance, e.symm.normalSpace, inferInstance, ?_, linear_of_discrete h, ?_⟩
  · exact fun D hd ↦ isLindelof_univ_iff.mp (isLindelof_iff_isLindelof_univ.mp (h D hd))
  intro hL
  have he : IsLindelof (range e) := isLindelof_range e.continuous
  rw [e.surjective.range_eq] at he
  exact s.not_lindelof (isLindelof_univ_iff.mp he)

assert_standard_axioms example_of_scale

end TopologyByExample.OpenProblems.Resolved.NormalRanks
