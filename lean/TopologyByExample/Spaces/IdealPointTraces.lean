/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointCrowded
public import TopologyByExample.Spaces.IdealPointPytkeev
public import Mathlib.Topology.Instances.Rat

/-!
# Infinite traces on ordinary basic open sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.IdealPoint

variable {X : Type} [TopologicalSpace X] [T1Space X] [∀ x : X, NeBot (𝓝[≠] x)]
    [Countable X] [SecondCountableTopology X]

theorem nowhere_pytkeev : PytkeevSpace (nowhere X).Domain := by
  refine (nowhere X).pytkeev_iff.mpr fun A ha ↦ ?_
  let U := interior (closure A)
  obtain ⟨x, hx⟩ := show U.Nonempty from ne_empty_iff_nonempty.mp ha
  let I := {V ∈ countableBasis X | V ⊆ U}
  have hI : I.Countable := (countable_countableBasis X).mono fun _ h ↦ h.1
  have hi : I.Nonempty := by
    obtain ⟨V, hv, -, hs⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open
      hx isOpen_interior
    exact ⟨V, hv, hs⟩
  have : Countable I := hI
  have : Nonempty I := hi.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat I
  refine ⟨fun n ↦ (e n).val ∩ A, fun n ↦ ⟨inter_subset_right,
    infinite_trace (isOpen_of_mem_countableBasis (e n).property.1)
      (nonempty_of_mem_countableBasis (e n).property.1)
      ((e n).property.2.trans interior_subset)⟩, ?_⟩
  intro S hs
  have hn : ¬ U ⊆ closure S := by
    intro h
    have hm : x ∈ interior (closure S) := interior_maximal h isOpen_interior hx
    exact (show interior (closure S) = ∅ from hs).le hm
  obtain ⟨y, hy, hy'⟩ := not_subset.mp hn
  obtain ⟨V, hv, -, hu⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open
    (show y ∈ U \ closure S from ⟨hy, hy'⟩) (isOpen_interior.sdiff isClosed_closure)
  obtain ⟨n, hn⟩ := he ⟨V, hv, hu.trans sdiff_subset⟩
  refine ⟨n, ?_⟩
  change (e n).val ∩ A ⊆ Sᶜ
  rw [hn]
  exact fun _ h hm ↦ (hu h.1).2 (subset_closure hm)

/-- The nowhere dense ideal in the usual rational line. -/
abbrev rational : System ℚ := nowhere ℚ

theorem rational_tall : rational.Tall := nowhere_tall

theorem rational_not_fan : ¬FanTightness .fin rational.Domain := nowhere_not_fan

theorem rational_pytkeev : PytkeevSpace rational.Domain := nowhere_pytkeev

end TopologyByExample.IdealPoint
