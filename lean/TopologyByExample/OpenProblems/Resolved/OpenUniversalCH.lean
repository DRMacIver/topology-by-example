/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
import TopologyByExample.OpenProblems.Resolved.EntangledSet
import TopologyByExample.OpenProblems.Resolved.SplitUniversal

/-!
# A nonmetrizable compactum with a hereditarily Lindelöf open universal

Assume the continuum hypothesis. The unit interval split at the points of an entangled set of reals
is a compact Hausdorff space that is not second countable. Its open subsets, topologized by the
positions of their ends at split points, form a regular Hausdorff hereditarily Lindelöf space that
parametrizes a universal open set. A hereditarily Lindelöf space is hereditarily ccc, so the same
example shows that a compact Hausdorff space with a universal open set parametrized by a regular
hereditarily ccc space need not be second countable.

The questions are Questions 1.8 and 1.9 of the chapter on the Galway Topology Colloquium in
*Open Problems in Topology II*.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.OpenUniversals

open Opit2Ch57To70 SplitUniversal

/-- Under the continuum hypothesis some compact Hausdorff space that is not second countable has a
universal open set parametrized by a regular Hausdorff hereditarily Lindelöf space. -/
theorem exists_example (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ∃ (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
      CompactSpace X ∧ T2Space X ∧ ¬SecondCountableTopology X ∧ RegularSpace Y ∧ T2Space Y ∧
        HereditarilyLindelofSpace Y ∧ HasOpenUniversal X Y := by
  obtain ⟨e, hi, he, hent⟩ := EntangledSet.exists_entangled hCH
  exact ⟨Split e, Par he hi, inferInstance, inferInstance, inferInstance, inferInstance,
    not_secondCountable he hi, inferInstance, inferInstance, hereditarilyLindelof hent,
    _, isOpen_mem, fun V hV ↦ ⟨⟨V, hV⟩, rfl⟩⟩

/-- A hereditarily Lindelöf space has countable cellularity. -/
theorem topCellularity_le (X : Type) [TopologicalSpace X] [HereditarilyLindelofSpace X] :
    topCellularity X ≤ ℵ₀ := by
  refine csSup_le' ?_
  rintro κ ⟨𝒰, h𝒰, hd, rfl⟩
  rw [le_aleph0_iff_set_countable]
  have hL : IsLindelof (⋃₀ 𝒰) := HereditarilyLindelofSpace.isLindelof _
  obtain ⟨r, hc, hcov⟩ := hL.elim_countable_subcover (fun U : 𝒰 ↦ (U : Set X))
    (fun U ↦ (h𝒰 U U.property).1) (sUnion_eq_iUnion).subset
  refine (hc.image Subtype.val).mono fun U hU ↦ ?_
  obtain ⟨x, hx⟩ := (h𝒰 U hU).2
  obtain ⟨V, hV, hxV⟩ := mem_iUnion₂.1 (hcov ⟨U, hU, hx⟩)
  by_contra hn
  exact (disjoint_left.1 (hd hU V.property fun h ↦ hn ⟨V, hV, h.symm⟩)) hx hxV

/-- The statement of TBE-OP-2642 under the continuum hypothesis. -/
theorem op2642_of_ch (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    GalwayCompactNonMetrizableOpenUniversalHereditarilyLindelof := by
  obtain ⟨X, Y, _, _, hX, hT, hn, hr, hT', hL, hu⟩ := exists_example hCH
  refine ⟨X, Y, _, _, hX, hT, fun hm ↦ hn ?_, hr, hT', hL, hu⟩
  let := metrizableSpaceMetric X
  infer_instance

/-- The statement of TBE-OP-3042 fails under the continuum hypothesis. -/
theorem op3042_of_ch (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ¬ GalwayCompactOpenUniversalHereditarilyCccMetrizable := by
  intro h
  obtain ⟨X, Y, _, _, hX, hT, hn, hr, hT', hL, hu⟩ := exists_example hCH
  exact hn (h X Y hX hT hr hT' (fun S ↦ topCellularity_le S) hu)

end TopologyByExample.OpenProblems.Resolved.OpenUniversals
