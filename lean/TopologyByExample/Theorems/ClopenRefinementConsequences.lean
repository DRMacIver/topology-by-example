/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClopenRefinementObstruction
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.SmallClasses

/-!
# Finiteness consequences of extremal disconnectedness

Both countable spread and complete normality preclude an infinite countably compact
subset in an extremally disconnected Hausdorff space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.ExtremalCompactness

variable {X : Type*} [TopologicalSpace X] [T2Space X] [ExtremallyDisconnected X]

/-- Countable spread excludes the discrete continuum forced by countable compactness. -/
theorem finite_of_countableSpread [CountableSpread X] {K : Set X}
    (hk : IsCountablyCompact K) : K.Finite := by
  by_contra hi
  obtain ⟨_, p, V, _, _, ho, hv⟩ := discrete_family hk hi
  have hc := Cardinal.mk_le_aleph0_iff.mpr
    (CountableSpread.countable_index p V (fun s ↦ (ho s).2) hv)
  rw [Cardinal.mk_set, Cardinal.mk_nat] at hc
  exact (Cardinal.cantor _).not_ge hc

section CountableSpread

variable [CountableSpread X]

/-- Countable compactness and countable spread force finiteness. -/
theorem finite_spread [CountablyCompactSpace X] : Finite X :=
  finite_univ_iff.mp (finite_of_countableSpread isClosed_univ.isCountablyCompact)

/-- Every compact subset is finite under countable spread. -/
theorem anticompact_spread : AnticompactSpace X :=
  ⟨fun _ h ↦ finite_of_countableSpread h.isCountablyCompact⟩

/-- Every countably compact subset is closed under countable spread. -/
theorem stronglyKC_spread : StronglyKCSpace X :=
  ⟨fun _ h ↦ (finite_of_countableSpread h).isClosed⟩

end CountableSpread

section CompletelyNormal

variable [CompletelyNormalSpace X]

/-- Countable compactness and complete normality force finiteness. -/
theorem finite_normal [CountablyCompactSpace X] : Finite X :=
  finite_univ_iff.mp (finite_of_completelyNormal isClosed_univ.isCountablyCompact)

/-- Every compact subset is finite under complete normality. -/
theorem anticompact_normal : AnticompactSpace X :=
  ⟨fun _ h ↦ finite_of_completelyNormal h.isCountablyCompact⟩

/-- Every countably compact subset is closed under complete normality. -/
theorem stronglyKC_normal : StronglyKCSpace X :=
  ⟨fun _ h ↦ (finite_of_completelyNormal h).isClosed⟩

end CompletelyNormal

end TopologyByExample.ExtremalCompactness
