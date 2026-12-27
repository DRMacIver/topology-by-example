/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinOpenPart
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.Opit1SetTheoretic

/-!
# Homogeneous connected open subspaces under CH

Deleting a hyperplane from a Bernstein colour gives a common witness to the two
consistency statements.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.VerticalSections

open Cardinal Opit1GeneralContinuaAlgCp Opit1SetTheoretic

/-- TBE-OP-2190, the negative consistency direction. -/
theorem op2190 (ch : continuum.{0} = ℵ₁) :
    ¬ FitzpatrickZhouOpenConnectedHomogeneousInCdhMetricIsCdh := by
  obtain ⟨X, hc, hd, U, ho, hu, hh, hn⟩ := VerticalBernstein.pair_exists ch
  intro h
  exact hn ⟨(h X inferInstance hc ⟨inferInstance, hd.out⟩ U ho
    (isConnected_iff_connectedSpace.mpr hu) hh.out).2⟩

/-- TBE-OP-3686, the affirmative consistency direction. -/
theorem op3686 (ch : continuum.{0} = ℵ₁) :
    WatsonConnectedCdhOpenConnectedHomogeneousNotCdh := by
  obtain ⟨X, hc, hd, U, ho, hu, hh, hn⟩ := VerticalBernstein.pair_exists ch
  exact ⟨X, inferInstance, U, inferInstance, hc, ⟨inferInstance, hd.out⟩, ho,
    Set.nonempty_coe_sort.mp hu.toNonempty, hu, hh.out, fun e ↦ hn ⟨e.2⟩⟩

end TopologyByExample.OpenProblems.Resolved.VerticalSections
